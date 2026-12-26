# Input: the JSON from the post queue's list_posts tool (stage "published").
# Output: one TSV row per post. A post is "settled" when it has a snapshot captured
# on or after the day of metricsAt; its first such snapshot is the one compared.
# Usage: jq -r -f settled.jq posts.json

def num: if . == null then "" else tostring end;

["status", "platform", "id", "posted_utc", "weekday", "views", "likes", "replies", "clicks", "eng_per_100_views", "chars", "link", "images", "title", "first_line"],
(.posts
 | map(
     (.metricsAt[0:10]) as $day
     | ((.metrics // []) | map(select(.capturedAt[0:10] >= $day)) | sort_by(.capturedAt) | first) as $s
     | {
         status: (if $s then "settled" elif ((.metrics // []) | length) > 0 then "too-early" else "no-numbers" end),
         platform, id,
         posted: .postedAt[0:16],
         weekday: (.postedAt[0:19] + "Z" | fromdate | strftime("%a")),
         views: $s.views, likes: $s.likes, replies: $s.replies, clicks: $s.clicks,
         eng: (if ($s.views // 0) > 0 and ($s.likes != null or $s.replies != null) then (((($s.likes // 0) + ($s.replies // 0)) * 1000 / $s.views | round) / 10) else null end),
         chars: (.body | length),
         link: (if (.body | test("https?://")) then "yes" else "no" end),
         images: (.images | length),
         title: (.title // ""),
         first_line: (.body | split("\n") | map(select(length > 0)) | first // "")
       })
 | sort_by(.status != "settled", .platform, -(.views // 0))
 | .[]
 | [.status, .platform, .id, .posted, .weekday, (.views | num), (.likes | num), (.replies | num), (.clicks | num), (.eng | num), .chars, .link, .images, .title, .first_line])
| @tsv
