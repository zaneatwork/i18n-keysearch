i18n-keysearch
===========

Has this ever happened to you?
- You find the perfect localization key in your locale yaml file
- You want to use it somewhere in your rails app
- You gotta find the full key name

Now you're manually scrolling through the file trying to use your eyes as a very inefficient YAML processer.

Instead of that, just find the line number of the localization value you want the full key for (say, Line #1234) and feed it to this script
```
$: i18n-keysearch 1234

Line #1234
Key: "my.long.translation.key.greeting"
Value: Hello World! 
```

## Usage

Download this script and run it from inside your Rails app:
```
ruby ~/whatever_dir/i18n-keysearch.rb 1234
```

Alternatively, put it in your Rails app's `bin` dir and mark it as executable.
```
cp i18n-keysearch/i18n-keysearch.rb myproj/bin/i18n-keysearch
chmod +x myproj/bin/i18n-keysearch
```

Then you can run it to your heart's content using:
```
bin/i18n-keysearch 1234
```

## Options:
- `-b config/locales/somelocale.yml` specify a different **B**ase locale (default is en.yml)
- `-h` command **H**elp (show these flags) 
