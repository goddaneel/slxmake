------ global
set_project('slxmake');

set_policy('network.mode', 'private');

add_moduledirs(path.join(os.projectdir(), 'custom', 'modules'));





------ includes
----- plan
includes('plan/debian');





------ task
----- main
task('task_main')
    on_run(function ()
        --- import
        import('core.base.task');
        import('slxmake');


        --- variable
        -- init
        local _lt_init = slxmake.init.init({work_tree = true});

        -- option
        local _lt_option = slxmake.check.option({'plan'});


        --- plan
        if _lt_option.plan == 'debian' then
            task.run('task_plan_debian', {});
        end
    end)


    set_menu {
        -- info
        usage = 'xmake task_main',
        description = 'Main Task.',

        -- option
        options = {
            {'p', 'plan', 'kv', 'debian', 'Plan Type.'},
        }
    }
task_end();
