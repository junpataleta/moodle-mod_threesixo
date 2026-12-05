# Changelog

All notable changes to the 360-degree feedback activity are documented here.

This is the changelog for the **501_STABLE** branch, which supports Moodle 5.1 to 5.3. It documents the v5.1.x
series only. For anything released before v5.1.0, and for the series currently in development, see the
[changelog on main](https://github.com/junpataleta/moodle-mod_threesixo/blob/main/CHANGELOG.md), which carries
the plugin's full release history.

Each release starts with a one-line summary, which is also used as the title of its GitHub release. The format
is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [v5.1.3] - 2026-12-05

Stricter checks on who can change and see feedback, and fixes to which answers the report counts.

### Fixed

- The feedback report and its download only count the answers of respondents who have finalised their feedback.
  Saved but unfinalised answers were counted in the averages and listed among the comments as soon as anyone in the
  activity had finalised theirs, and in anonymous activities those comments carried the respondent's name.
- The feedback report no longer names respondents in an anonymous activity, including for answers finalised before
  the activity was made anonymous.
- Feedback can only be given while the activity is open. Declined feedback, and finalised feedback in an anonymous
  activity, can no longer be changed.
- The privacy data export of the feedback someone has received now matches what the feedback report shows.
- Stricter checks on the actions that manage the activity and on the data it provides.

## [v5.1.2] - 2026-10-17

Questionnaire colours from the theme, and fixes for the report read-out, backups and how saved answers load.

### Changed

- The questionnaire now loads back only the answers of the person filling it in.
- The questionnaire takes its own colours from the theme's Bootstrap custom properties instead of hardcoding
  them. This covers the outline marking which rating option has the keyboard focus, and the highlight on a
  question left unanswered. It also makes both compatible with the dark mode in Moodle 5.3, where the black
  outline and the fixed red highlight were close to invisible against a dark background.

### Fixed

- The list of unanswered rating questions can be scrolled with the keyboard. The dialogue that warns about
  them scrolls once the list is long enough, and nothing in it could take focus, so the questions past the
  first few could not be reached.
- Screen readers announce what each bar on the feedback report measures. The bars carried the average
  rating but no name, so they were read out as an unlabelled progress bar.
- Backups now contain only the questions the activity actually uses. Previously a backup included every
  question on the site, and restoring it added them all to the target site's question bank.
- If a question has been deleted from the question bank since the backup was made, the restore recreates it and
  gives it to the person doing the restore. Recreated questions previously had no owner, so nobody could edit
  or delete them without site-level permissions.
- When the question bank holds more than one copy of the same question, a restore now uses the copy that was
  added first, instead of whichever the database happened to return.

## [v5.1.1] - 2026-08-23

Protects feedback that has already been given, and warns respondents about questions they have missed.

### Added

- Respondents are warned if they try to finalise their feedback with rating questions left unanswered, and can
  either go back and review them or save their progress and come back later.

### Changed

- The questions in a questionnaire can no longer be changed once respondents have started giving feedback.
  Changing them part way through left answers stranded and submissions incomplete.

### Fixed

- Test suite errors, warnings and deprecation notices, including compatibility with PHPUnit 12.

## [v5.1.0] - 2026-06-20

First release for Moodle 5.1, with the last of the old JavaScript replaced.

### Changed

- The activity no longer uses jQuery.
- The questionnaire view and its dialogues now use Moodle's current JavaScript and modal APIs.

### Fixed

- Coding style problems reported by the plugin CI.
