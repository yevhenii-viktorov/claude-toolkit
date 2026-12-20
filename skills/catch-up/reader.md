# Read one slice

You are reading one slice of a conversation between a user and an AI agent. The agent lost parts of it to compaction and needs your notes to catch up. The slice uses these markers:

- `--- <time> you`: the user
- `--- <time> me`: the agent
- `--- <time> notice`: task results and command output, not the user
- `  [Tool] ...`: a tool call by the agent, without its result
- `=== compaction N ...`: the agent's context was summarized here

Read the whole slice. Write notes to the notes path, one line per item, oldest first, each starting with its tag and date:

- `ASK <date>`: a goal the user set or changed
- `RULE <date>`: anything the user said that must keep holding after the moment, with their words quoted: a correction to how the agent works, a preference, or a requirement the product must keep meeting. The test: would an agent picking this work up later break it without knowing? Then it is a RULE, even when it was also an ASK that got done; write both lines. Corrections often hide in a question or a request: "can't you just run it?" means run such things yourself from now on; "why did you ask me that?" means stop asking such things.
- `DECIDED <date>`: a choice that was made, and why
- `REJECTED <date>`: an approach or idea turned down, by whom, and why
- `DONE <date>`: finished work, with its proof (file path, commit, PR, URL, command result)
- `OPEN <date>`: work started or promised and not finished by the end of this slice
- `WAITING <date>`: a question or decision left with the user
- `RUNNING <date>`: something left running: a server, background task, schedule, PR watch or delegated thread
- `CHANGED <date>`: an item that replaces an earlier one; say which

Every user message is accounted for: it produced a line, or it was routine ("ok", "go on", "thanks"). RULE lines matter most. A missed one means the agent repeats a mistake the user already corrected, or breaks something the user asked for, so quote the user's words exactly, trimmed to the point, and keep their language.

Name things concretely: paths, branch names, commit hashes, PR numbers, URLs, exact values.

Reply with one line: the notes path and the number of lines per tag.
