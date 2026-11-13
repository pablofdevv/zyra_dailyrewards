fx_version 'cerulean'
game 'gta5'

description 'Zyra Daily Rewards'
author 'Zyra Store'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'locales/tr.lua',
    'locales/en.lua',
    'config/config.lua',
}

client_scripts {
    'client/main.lua',
}

server_scripts {
    'server/main.lua',
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/app.js',
    'html/css/evogria-font.css',
    'html/fonts/Evogria.otf',
    'html/fonts/Evogria_italic.otf',
}

lua54 'yes'
