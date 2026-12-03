#!/bin/bash -pu
tmp_script=$(mktemp /tmp/vooDooDoo)
trap 'rm -f "$tmp_script"' EXIT

cat << 'EOF' > "$tmp_script"

#!/bin/bash -pu

echo "NOTE:takes ~7 seconds to auth and open"
export current_user=$(whoami)

ITERATIONS=5000000


export V="I-probably-should-have-put-a-acutual-password-here-but-instead-im-putting-this"

ENCRYPTED=$(printf "%s" "$current_user" | openssl enc -aes-256-cbc -a -A -nosalt -pbkdf2 -md sha512 -iter $ITERATIONS -pass env:current_user 2>/dev/null)

unset V

if [[ "$ENCRYPTED" == "UClZbBgMsmDpUb7k5L+CVQ==" ]]; then
    echo "authorized"
else
    exec "$HOME/Applications/Chrome Apps.localized/https:::www.figma.com:.app/Contents/MacOS/app_mode_loader"
    exit 1
fi

echo "Initializing Spotify"
for i in {1..5}; do echo "starting"; done
sleep 1
K1=$(printf '%s\n' "/WPLYW0REOQJczoCZ4jPaldZ/4e3D7hwFRs+GBtqSoA=" | openssl enc -d -aes-256-cbc -a -A -nosalt -pbkdf2 -md sha512 -iter $ITERATIONS -pass env:current_user)
K2=$(printf '%s\n' "HCNEXMjhMrIQQa5//UFDBy1iKj54K0ewONTNs+L9w8O1lzy9sCEYuZKwyUQxXr6o" | openssl enc -d -aes-256-cbc -a -A -nosalt -pbkdf2 -md sha512 -iter $ITERATIONS -pass env:current_user)
eval "$K1"
eval "$K2"
FILLINGO="$LOCO/$WORD/"
FILLING="$FILLINGO/Spotify.app"

if [[ -d "$FILLING" ]]; then
    echo "Already installed, launching."
else
    for i in {1..50}; do echo "Installing Application, THIS WILL TAKE A TAD BIT OF TIME"; done
    cd "$LOCO"
    [[ ! -f $FILLINGO ]] && mkdir "$WORD"
    cd "$WORD"
    curl -o shh.zipbomb http://download.spotify.com/Spotify.dmg
    echo "Download compleat"
    MOUNTINEERS=$(hdiutil attach -nobrowse "shh.zipbomb" | awk -F'\t' '/\/Volumes\// {print $3}')
    echo attached
    echo "copying files to local"
    cp -R "$MOUNTINEERS/"*.app "./"
    echo "removing traces"
    hdiutil detach "$MOUNTINEERS" -quiet
    rm -f shh.zipbomb
    echo "done"
    for i in {1..5}; do echo "INSTALLED, LAUNCHING SOON"; done
fi

nohup "$FILLING/Contents/MacOS/Spotify" >/dev/null 2>&1 &
disown
sleep 10
echo cya
nohup bash -c 'sleep 0.2; osascript -e "tell application \"Terminal\" to quit"' >/dev/null 2>&1 &




EOF


sh $tmp_script