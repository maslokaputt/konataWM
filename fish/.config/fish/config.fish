source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

fish_add_path /home/maslo/.spicetify
starship init fish | source
#set -gx JAVA_HOME /usr/lib/jvm/java-8-openjdk   # lub $HOME/jdk/jdk8u412-b08
#set -gx PATH $JAVA_HOME/bin $PATH
