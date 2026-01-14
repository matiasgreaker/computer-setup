winget install sumatrapdf Notepad++.Notepad++ microsoft.visualstudiocode 7zip.7zip Microsoft.PowerShell
winget install -e --id SpeedCrunch.SpeedCrunch
winget install --id Git.Git -e --source winget --custom '/Components="gitlfs,scalar" /SSHOption=ExternalOpenSSH /BashTerminalOption=ConHost /EditorOption=nano /UseCredentialManager=Disabled'
winget install --scope machine Python.Python.3.14
winget install --id=astral-sh.uv -e

Install-Module -Name z


# Installing 4.8 dev pack (do not think I need this normally, only at sensibel)
# winget install Microsoft.DotNet.Framework.DeveloperPack_4

# Setup git, email and user name in git
$GitConfig=@'
[core]
	editor = \"C:\\Users\\MatiasGreaker\\AppData\\Local\\Programs\\Microsoft VS Code\\bin\\code\" --wait

[alias]
  	glog = log --all --pretty='format:%d %Cgreen%h%Creset %an - %s' --graph
    lb = !git reflog show --pretty=format:'%gs ~ %gd' --date=relative | grep 'checkout:' | grep -oE '[^ ]+ ~ .*' | awk -F~ '!seen[$1]++' | head -n 10 | awk -F' ~ HEAD@{' '{printf(\"  \\033[33m%s: \\033[37m %s\\033[0m\\n\", substr($2, 1, length($2)-1), $1)}'
	# Never run `git push --force`.
	# Be safe and use --force-with-lease
	pushf = push --force-with-lease

[user]
	name = Matias Greaker
	email = matias.greaker@gmail.com
[push]
	autoSetupRemote = true
'@

echo $GitConfig > ~/.gitconfig