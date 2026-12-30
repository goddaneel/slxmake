------ task
----- plan
---- debian
task('task_plan_debian')
    on_run(function ()
        --- import
        import('core.base.task');
        import('slxmake');


        --- variable
        -- init
        local _lt_init = slxmake.init.init();

        -- default
        local _lt_default = _lt_init.default;

        -- path
        local _lt_local = {
            prefix = path.join(_lt_init.env.work.prefix, 'debian'),
            export = path.join(_lt_init.env.work.export, 'debian'),
            debian = {},
        };


        --- debian
        -- deb
        _lt_local.debian.package = path.join(
            _lt_local.export, table.concat(
                {
                    _lt_default.name, '_',
                    _lt_default.version, '_',
                    _lt_default.package.debian.arch, '.deb'
                }
            )
        );

        -- control
        _lt_local.debian.control = slxmake.dpkg.control(
            path.join(_lt_init.env.work.middle, 'debian'),
            {
                Package = _lt_default.name,
                Architecture = _lt_default.package.debian.arch,
                Depends = _lt_default.package.debian.depends,
                Description = _lt_default.title,
                Maintainer = _lt_default.author,
                Version = _lt_default.version
            }
        );


        --- tree
        -- rmdir
        if os.exists(_lt_local.prefix) then
            os.rmdir(_lt_local.prefix);
        end

        if os.exists(_lt_local.export) then
            os.rmdir(_lt_local.export);
        end

        -- tree
        slxmake.tree.tree(
            {
                {
                    {dest = _lt_local.export, mod = {'0755'}},
                },

                {
                    {dest = _lt_local.prefix, mod = {'0755'}},
                    {dest = 'DEBIAN', mod = {'0755'}},
                    {
                        src = _lt_local.debian.control,
                        dest = 'control', mod = {'0644'},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = 'usr', mod = {'0755'}},
                    {dest = 'share', mod = {'0755'}},
                    {dest = 'slxmake', mod = {'0755'}},
                    {dest = 'main', mod = {'0755'}},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            'custom', 'modules'
                        ),
                        mod = {'0755'},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = 'usr'}, {dest = 'share'},
                    {dest = 'slxmake'}, {dest = 'main'},
                    {dest = 'project', mod = {'0755'}},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            'Default.json'
                        ),
                        mod = {'0644'},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = 'usr'}, {dest = 'share'},
                    {dest = 'slxmake'}, {dest = 'main'}, {dest = 'project'},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            'LICENSE'
                        ),
                        mod = {'0644'},
                    },
                },
            }
        );



        --- debian
        --deb
        slxmake.dpkg.deb(
            _lt_local.prefix,
            _lt_local.debian.package,
            _lt_default.package.debian.hash_type
        );
    end)
task_end();
