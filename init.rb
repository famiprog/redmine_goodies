Redmine::Plugin.register :redmine_goodies do
    name 'Redmine Goodies'
    author 'famiprog'
    description 'For detailed documentation see the link below.'
    version '2.4.0'
    # sprite_icon (SVG icons) is used => Redmine >= 6.0
    requires_redmine version_or_higher: '6.0.0'
    url 'https://github.com/famiprog/redmine_goodies'
    author_url 'https://github.com/famiprog'

    settings :default => {'empty' => true,
                            :organize_custom_queries => '1',
                            :remove_lazy_loading => '1',
                            :collapsible_images => '0',
                            :reposition_context_submenu => '1',
                            :context_submenu_max_height => '',
                            :fields_to_quick_edit => '',
                            :add_parent_to_quick_edit => '0',
                            :enable_issue_reorder => '1',
                            :reorder_enable_for => 'any',
                            :reorder_specified_fields => '',
                            :my_quick_menu_enabled => '0',
                            :my_quick_menu_pairs => ''}, 
             :partial => 'settings/redmine_goodies_settings'

    menu :top_menu, :my_quick_menu_item,
         { :controller => 'redmine_goodies_my_quick_menu', :action => 'show' },
         :caption => :my_quick_menu_link,
         :before => :home,
         :if => proc { |_p| RedmineGoodiesSettings.my_quick_menu_enabled? }
  
    require File.expand_path('lib/redmine_goodies_hook_listener', __dir__)
    require File.expand_path('lib/redmine_goodies_settings', __dir__)
    require File.expand_path('lib/redmine_goodies_quick_edit_helper', __dir__)
    require File.expand_path('lib/redmine_goodies_macros', __dir__)
    Redmine::Hook::Helper.include QuestionsSystemHelper
    ApplicationController.send(:include, RedmineGoodiesControllerPatch)
end
