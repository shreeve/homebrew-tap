name=Ripsaw
repo=shreeve/ripsaw
checkout=ripsaw
cask=ripsaw-app
min_macos=14.0
keep='your settings and job history'
command_path=Contents/Helpers/ripsaw
universal=yes
# The public install.sh also serves Linux and pinned versions, and runs this one on a Mac.
installer=app/install.sh
address=install.sh
# Before 0.5.11 the installer put a separate command in ~/.local/bin.
standalone=github.com/shreeve/ripsaw/cmd/ripsaw
# The pool runs from inside the app, and work goes on while the app is replaced.
running=Contents/MacOS/

# GitHub builds Ripsaw, because Linux and Intel Macs need their own machines. It signs with the
# repository's secrets, which hold the same certificate and Ripsaw's own update key.
workflow=release.yml
homebrew=(Formula/ripsaw.rb Casks/ripsaw-app.rb)
trial() { SIGN="$identity" NOTARY_PROFILE="$profile" scripts/package-release.sh "$tag" >&2 && echo "$root/dist"; }
page() { scripts/release-notes.sh "$tag" --page; }
public_key() { plutil -extract SUPublicEDKey raw app/Mac/Info.plist; }
