# Changelog

## 0.3.0 - 2026-12-10

Breaking: Factorial identifiers are strings.

- Defaults to Factorial API version `2026-10-01` (was `2026-04-01`, which
  Factorial retires on 2027-01-15). Since `2026-07-01` Factorial sends and
  expects every identifier as a string, and new ones exceed integer ranges.
- Sends every identifier the client builds as a string: `employee_id`,
  `company_id`, `location_id` and `work_area_id` in shift bodies; `ids`,
  `employee_ids` and `author_id` in bulk deletes; `employee_ids[]` and
  `location_ids[]` shift filters. Integers are still accepted and converted.
- `bulk_delete_shifts/2` accepts string IDs; it rejects only IDs that are
  neither strings nor integers, or blank.
- `create_shift/2` and `bulk_create_shifts/2` return `:invalid_ids` for an ID
  that is neither a string nor an integer.
- `list_team_employee_ids/1` returns string IDs.
- Covers the 2026-10-01 reference of the endpoints the client wraps:
  `bulk_create_shifts/2` takes `extra_hours`, `state`, `creation_mode`,
  `default_shift_id`, `template_week_id`, `unassigned_shift_id`, `leave_id` and
  `author_id` per shift, and `planned_breaks` (pass
  `%{shifts: ..., planned_breaks: ...}`); `list_shifts/2` takes `:ids` and
  `:without_ids`; `list_attendance_shifts/4` takes `:ids` and `:employee_ids`;
  `bulk_delete_shifts/2` documents `destroy_backup_shifts`.
- `false` values in shift bodies (`extra_hours: false`) are sent instead of
  dropped.
- Adds `FactorialHR.ID` (`normalize/1`, `normalize_list/1`, `cast/1`) and
  `FactorialHR.Config.default_api_version/0`.
- Removes the internal `FactorialHR.Config.parse_int/1`.

## 0.2.1 - 2026-06-19

- Rejects selectorless `bulk_delete_shifts/2` requests before calling
  Factorial's destructive bulk-delete endpoint.
- Validates required shift fields locally and parses numeric shift IDs provided
  as strings.
- Returns `:unexpected_response` for unknown successful bulk-create payloads.
- Preserves SDK authentication and JSON headers when callers add custom
  `req_options[:headers]`.
- Returns structured `:invalid_config` errors for invalid URL/version options.
- Avoids repeated list appends while collecting paginated results.

## 0.2.0 - 2026-06-18

- Renames the package from `factorial_hr_ex` to `factorial_hr` before the first
  Hex.pm publication.
- Renames the public module from `FactorialHREx` to `FactorialHR`.
- Refines public README, scope, security and contribution documentation.
- Aligns generated documentation source links with the release tag.

## 0.1.0 - 2026-06-18

- Initial generic Factorial HR client.
- Supports API key and bearer auth, date-based API versions, cursor pagination,
  employee/location/work-area/team catalogs, attendance shifts,
  shift-management CRUD helpers, contract versions and compensations.
- Adds structured errors and optional telemetry events.
