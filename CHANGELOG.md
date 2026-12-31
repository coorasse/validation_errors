## [Unreleased]

- Do not load `ActiveRecord::Base` when the gem is required. Loading it that early made Rails copy an empty
  `filter_parameters` list into `ActiveRecord::Base.filter_attributes`, so secret columns were not filtered in logged
  SQL and in `inspect`.

## [0.3.1] - 2025-08-12

- Documentation changes and some more tests to specify how to track errors on nested associations.

## [0.3.0] - 2024-11-05

- Fix persistance in case of rolled back transactions.
- Filter `Rails.application.config.filter_parameters` by default. Does not support procs. 

## [0.2.0] - 2022-12-29

- Allow to use a custom action name when tracking errors.

## [0.1.0] - 2022-09-19

- Initial release.
