// printsign prints flat artwork onto a blank white panel in every frame of a video.
//
//	go run . in.mp4 art.png out.mp4 "x,y x,y x,y x,y"
//
// The corners are the panel's top-left, top-right, bottom-right and bottom-left in the first frame.
// Hands may cover the panel's right edge below its top third; the other three edges must stay in view.
package main

import (
	"fmt"
	"math"
	"os"
	"os/exec"
	"sort"
	"strings"
)

type pt struct{ x, y float64 }

type quad [4]pt // top-left, top-right, bottom-right, bottom-left

func must(err error) {
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}

func smooth(a, b, x float64) float64 {
	t := math.Max(0, math.Min(1, (x-a)/(b-a)))
	return t * t * (3 - 2*t)
}

func decode(path, filter string) []byte {
	cmd := exec.Command("ffmpeg", "-v", "error", "-i", path, "-vf", filter, "-f", "rawvideo", "-pix_fmt", "rgb24", "-")
	cmd.Stderr = os.Stderr
	raw, err := cmd.Output()
	must(err)
	return raw
}

// fit finds the line v = a + b*u through mostly good points: median slope, then a refit on the inliers.
func fit(p []pt) (a, b float64, inliers int) {
	var slopes []float64
	for i := range p {
		for j := i + 1; j < len(p); j++ {
			if d := p[j].x - p[i].x; math.Abs(d) > 4 {
				slopes = append(slopes, (p[j].y-p[i].y)/d)
			}
		}
	}
	if len(slopes) == 0 {
		return 0, 0, 0
	}
	b = median(slopes)
	rest := make([]float64, len(p))
	for i, q := range p {
		rest[i] = q.y - b*q.x
	}
	a = median(rest)
	var n, sx, sy, sxx, sxy float64
	for _, q := range p {
		if math.Abs(q.y-a-b*q.x) < 1.2 {
			n++
			sx += q.x
			sy += q.y
			sxx += q.x * q.x
			sxy += q.x * q.y
		}
	}
	if d := n*sxx - sx*sx; n > 5 && d > 0 {
		b = (n*sxy - sx*sy) / d
		a = (sy - b*sx) / n
	}
	return a, b, int(n)
}

func median(v []float64) float64 {
	sort.Float64s(v)
	return v[len(v)/2]
}

// track finds the panel in one frame, searching near where it was in the previous one.
func track(frame []byte, w, h int, prev quad) (c quad, white float64, ok bool) {
	c = prev
	dim := func(x, y float64) float64 {
		i, j := int(math.Round(x)), int(math.Round(y))
		if i < 0 || j < 0 || i >= w || j >= h {
			return 0
		}
		o := (j*w + i) * 3
		return float64(min(frame[o], frame[o+1], frame[o+2])) / 255
	}
	var face []float64
	for a := .15; a < .8; a += .01 {
		for b := .3; b < .8; b += .05 {
			face = append(face, dim(prev[0].x+a*(prev[1].x-prev[0].x), prev[0].y+b*(prev[3].y-prev[0].y)))
		}
	}
	white = median(face)
	reach := int(44 * float64(w) / 3072)
	// edge walks from outside the panel inwards to the sub-pixel point where it turns white
	edge := func(x, y, dx, dy float64) (float64, bool) {
		limit, last := .72*white, -1.0
		for i := -reach; i <= reach; i++ {
			v := dim(x+float64(i)*dx, y+float64(i)*dy)
			if last >= 0 && last < limit && v >= limit {
				solid := true
				for q := 1; q <= 4; q++ {
					if dim(x+float64(i+q)*dx, y+float64(i+q)*dy) < limit {
						solid = false
					}
				}
				if solid {
					return float64(i-1) + (limit-last)/(v-last), true
				}
			}
			last = v
		}
		return 0, false
	}
	var top, bottom, left, right []pt
	for a := .02; a < .985; a += .006 {
		x := math.Round(prev[0].x + a*(prev[1].x-prev[0].x))
		y := math.Round(prev[0].y + a*(prev[1].y-prev[0].y))
		if d, ok := edge(x, y, 0, 1); ok {
			top = append(top, pt{x, y + d})
		}
		y = math.Round(prev[3].y + a*(prev[2].y-prev[3].y))
		if d, ok := edge(x, y, 0, -1); ok && a < .975 {
			bottom = append(bottom, pt{x, y - d + 1})
		}
	}
	for b := .05; b < .95; b += .012 {
		y := math.Round(prev[0].y + b*(prev[3].y-prev[0].y))
		x := math.Round(prev[0].x + b*(prev[3].x-prev[0].x))
		if d, ok := edge(x, y, 1, 0); ok {
			left = append(left, pt{y, x + d})
		}
		x = math.Round(prev[1].x + b*(prev[2].x-prev[1].x))
		if d, ok := edge(x, y, -1, 0); ok && b < .36 {
			right = append(right, pt{y, x - d + 1})
		}
	}
	ta, tb, tn := fit(top)
	ba, bb, bn := fit(bottom)
	la, lb, ln := fit(left)
	if tn <= 40 || bn <= 40 || ln <= 15 {
		return c, white, false
	}
	ra := prev[1].x - lb*prev[1].y
	if len(right) > 4 {
		var rest []float64
		for _, q := range right {
			rest = append(rest, q.y-lb*q.x)
		}
		ra = median(rest)
	}
	cross := func(a, b, sa float64) pt {
		y := (a + b*sa) / (1 - b*lb)
		return pt{sa + lb*y, y}
	}
	return quad{cross(ta, tb, la), cross(ta, tb, ra), cross(ba, bb, ra), cross(ba, bb, la)}, white, true
}

func main() {
	if len(os.Args) != 5 {
		must(fmt.Errorf(`usage: printsign in.mp4 art.png out.mp4 "x,y x,y x,y x,y"`))
	}
	in, artPath, out := os.Args[1], os.Args[2], os.Args[3]
	probe, err := exec.Command("ffprobe", "-v", "error", "-select_streams", "v:0", "-show_entries", "stream=width,height,r_frame_rate", "-of", "csv=p=0", in).Output()
	must(err)
	var w, h int
	var fps string
	_, err = fmt.Sscanf(strings.ReplaceAll(string(probe), ",", " "), "%d %d %s", &w, &h, &fps)
	must(err)
	var first quad
	fields := strings.Fields(os.Args[4])
	if len(fields) != 4 {
		must(fmt.Errorf("need 4 corners, got %d", len(fields)))
	}
	for i, s := range fields {
		_, err := fmt.Sscanf(s, "%f,%f", &first[i].x, &first[i].y)
		must(err)
	}

	raw := decode(in, "null")
	size := w * h * 3
	n := len(raw) / size
	corners, whites := make([]quad, n), make([]float64, n)
	prev, lost := first, 0
	for f := range corners {
		c, white, ok := track(raw[f*size:(f+1)*size], w, h, prev)
		if !ok {
			lost++
			fmt.Printf("frame %d: LOST the panel\n", f)
		}
		corners[f], whites[f], prev = c, white, c
	}
	fmt.Printf("%d frames, %d lost, first corners %.1f\n", n, lost, corners[0])

	aw, ah := int(2*(first[1].x-first[0].x)), int(2*(first[3].y-first[0].y))
	art := decode(artPath, fmt.Sprintf("scale=%d:%d:flags=area", aw, ah))
	texel := func(x, y, ch int) float64 {
		if x < 0 || y < 0 || x >= aw || y >= ah {
			return 1
		}
		return float64(art[(y*aw+x)*3+ch]) / 255
	}
	sample := func(u, v float64, ch int) float64 {
		u, v = u*float64(aw)-.5, v*float64(ah)-.5
		x, y := int(math.Floor(u)), int(math.Floor(v))
		fx, fy := u-float64(x), v-float64(y)
		return (texel(x, y, ch)*(1-fx)+texel(x+1, y, ch)*fx)*(1-fy) + (texel(x, y+1, ch)*(1-fx)+texel(x+1, y+1, ch)*fx)*fy
	}

	enc := exec.Command("ffmpeg", "-v", "error", "-y", "-f", "rawvideo", "-pix_fmt", "rgb24", "-s", fmt.Sprintf("%dx%d", w, h), "-r", fps, "-i", "-",
		"-c:v", "libx264", "-crf", "14", "-preset", "medium", "-pix_fmt", "yuv420p", "-movflags", "+faststart", out)
	enc.Stderr = os.Stderr
	pipe, err := enc.StdinPipe()
	must(err)
	must(enc.Start())
	for f := 0; f < n; f++ {
		// average the corners over neighbouring frames so the print does not jitter
		var c quad
		total := 0.0
		for d := -3; d <= 3; d++ {
			if f+d < 0 || f+d >= n {
				continue
			}
			g := math.Exp(-float64(d*d) / 4)
			total += g
			for i := range c {
				c[i].x += g * corners[f+d][i].x
				c[i].y += g * corners[f+d][i].y
			}
		}
		for i := range c {
			c[i].x /= total
			c[i].y /= total
		}
		frame := raw[f*size : (f+1)*size]
		ux, uy, vx, vy := c[1].x-c[0].x, c[1].y-c[0].y, c[3].x-c[0].x, c[3].y-c[0].y
		gx, gy := c[2].x-c[1].x-c[3].x+c[0].x, c[2].y-c[1].y-c[3].y+c[0].y
		det := ux*vy - vx*uy
		panel := func(x, y float64) (u, v float64) {
			for i := 0; i < 4; i++ {
				px, py := x-c[0].x-gx*u*v, y-c[0].y-gy*u*v
				u, v = (px*vy-vx*py)/det, (ux*py-px*uy)/det
			}
			return u, v
		}
		x0, x1 := int(min(c[0].x, c[3].x)), int(max(c[1].x, c[2].x))+1
		y0, y1 := int(min(c[0].y, c[1].y)), int(max(c[2].y, c[3].y))+1
		for y := max(y0, 0); y <= y1 && y < h; y++ {
			for x := max(x0, 0); x <= x1 && x < w; x++ {
				u, v := panel(float64(x)+.5, float64(y)+.5)
				if u <= 0 || v <= 0 || u >= 1 || v >= 1 {
					continue
				}
				o := (y*w + x) * 3
				px := frame[o : o+3]
				lo, hi := float64(min(px[0], px[1], px[2]))/255, float64(max(px[0], px[1], px[2]))/255
				// Print only where the panel shows: bright and grey. Lower down, finger shadows are darker and warmer.
				dark, bright, grey, skin := .76, .92, .07, .13
				if v > .915 {
					dark, bright, grey, skin = .38, .55, .24, .34
				} else if v > .5 {
					dark, bright, grey, skin = .52, .70, .13, .20
				}
				m := smooth(dark, bright, lo/whites[f]) * (1 - smooth(grey, skin, hi-lo))
				if m == 0 {
					continue
				}
				var ink [3]float64
				for _, a := range [3]float64{-.33, 0, .33} {
					for _, b := range [3]float64{-.33, 0, .33} {
						uu, vv := panel(float64(x)+.5+a, float64(y)+.5+b)
						for ch := range ink {
							ink[ch] += sample(uu, vv, ch) / 9
						}
					}
				}
				for ch := range px {
					px[ch] = uint8(float64(px[ch])*(1-m*(1-(.10+.90*ink[ch]))) + .5)
				}
			}
		}
		_, err := pipe.Write(frame)
		must(err)
	}
	must(pipe.Close())
	must(enc.Wait())
}
