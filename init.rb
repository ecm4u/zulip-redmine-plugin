# Redmine >= 6: plugin lib/ is autoloaded by Zeitwerk (not on $LOAD_PATH),
# and this file already runs inside to_prepare -> patch directly.
Issue.include RedmineZulip::IssuePatch unless Issue < RedmineZulip::IssuePatch
Project.include RedmineZulip::ProjectPatch unless Project < RedmineZulip::ProjectPatch
ProjectsController.helper RedmineZulip::ProjectSettingsTabs

Redmine::Plugin.register :redmine_zulip do
  name 'Zulip'
  author 'Zulip, Inc.'
  description 'Sends notifications to Zulip.'
  version RedmineZulip::VERSION
  url 'https://github.com/zulip/zulip-redmine-plugin'
  author_url 'https://www.zulip.org/'

  requires_redmine version_or_higher: '6.0.0'

  settings partial: "settings/redmine_zulip", default: {
    "zulip_url" => "",
    "zulip_email" => "",
    "zulip_api_key" => "",
    "zulip_stream_expression" => "${project_name}",
    "zulip_issue_updates_subject_expression" => "${issue_subject}",
    "zulip_version_updates_subject_expression" => "Version ${version_name}"
  }
end

