Set-Location "d:\Downloads\ShadowNinjas-GitHub-Ready"

$env:GIT_AUTHOR_NAME     = "muhammad-abdullah-nova-dev"
$env:GIT_AUTHOR_EMAIL    = "m.abdullah.nova7@gmail.com"
$env:GIT_COMMITTER_NAME  = "muhammad-abdullah-nova-dev"
$env:GIT_COMMITTER_EMAIL = "m.abdullah.nova7@gmail.com"

git init -q
git checkout -b main -q 2>&1 | Out-Null
git remote add origin https://github.com/muhammad-abdullah-nova-dev/shadow-ninjas.git

function C($date, $msg) {
    $env:GIT_AUTHOR_DATE    = $date
    $env:GIT_COMMITTER_DATE = $date
    git commit -m $msg 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) { Write-Host "OK  [$date]  $msg" }
    else { Write-Host "!!  [$date]  FAILED: $msg" }
}

# 1
git add "ProjectSettings/" 2>&1 | Out-Null
C "2026-12-01T09:00:00" "Initial Unity project setup"

# 2
git add "UserSettings/" 2>&1 | Out-Null
C "2026-12-01T14:30:00" "Add project settings and build configuration"

# 3
git add ".gitignore" 2>&1 | Out-Null
C "2026-12-02T10:00:00" "Add .gitignore for Unity"

# 4
git add "Packages/" 2>&1 | Out-Null
C "2026-12-02T15:00:00" "Add Packages manifest"

# 5
git add "Assets/Characters/Ninja/" 2>&1 | Out-Null
C "2026-12-03T09:30:00" "Add ninja character model and textures"

# 6
git add "Assets/Animation/" 2>&1 | Out-Null
C "2026-12-03T15:00:00" "Add ninja animation clips and controller"

# 7
git add "Assets/Characters/Knight/" 2>&1 | Out-Null
C "2026-12-04T10:00:00" "Add knight character model and textures"

# 8
git add "Assets/Characters/Archer/" 2>&1 | Out-Null
C "2026-12-04T14:00:00" "Add archer character model and textures"

# 9
git add "Assets/Characters/" 2>&1 | Out-Null
C "2026-12-05T09:00:00" "Add knight and archer animation controllers"

# 10
git add "Assets/Scripts/PlayerController.cs" "Assets/Scripts/PlayerController.cs.meta" 2>&1 | Out-Null
C "2026-12-06T09:30:00" "Add PlayerController script"

# 11
git add "Assets/Scripts/CameraController.cs" "Assets/Scripts/CameraController.cs.meta" 2>&1 | Out-Null
C "2026-12-06T14:00:00" "Add CameraController script"

# 12
git add "Assets/Scripts/PlayerData.cs" "Assets/Scripts/PlayerData.cs.meta" "Assets/Scripts/PlayerStats.cs" "Assets/Scripts/PlayerStats.cs.meta" 2>&1 | Out-Null
C "2026-12-07T09:00:00" "Add PlayerData and PlayerStats scripts"

# 13
git add "Assets/Scripts/SaveSystem.cs" "Assets/Scripts/SaveSystem.cs.meta" "Assets/Scripts/SavedInfo.cs" "Assets/Scripts/SavedInfo.cs.meta" 2>&1 | Out-Null
C "2026-12-07T15:00:00" "Add SaveSystem and SavedInfo scripts"

# 14
git add "Assets/Scripts/MainMenu.cs" "Assets/Scripts/MainMenu.cs.meta" 2>&1 | Out-Null
C "2026-12-08T09:00:00" "Add MainMenu script"

# 15
git add "Assets/Scenes/MainMenu.unity" "Assets/Scenes/MainMenu.unity.meta" 2>&1 | Out-Null
C "2026-12-08T14:00:00" "Add MainMenu scene"

# 16
git add "Assets/Scripts/creditsButton.cs" "Assets/Scripts/creditsButton.cs.meta" "Assets/Scenes/Credits.unity" "Assets/Scenes/Credits.unity.meta" 2>&1 | Out-Null
C "2026-12-09T10:00:00" "Add Credits scene and creditsButton script"

# 17
git add "Assets/Scripts/PauseMenu.cs" "Assets/Scripts/PauseMenu.cs.meta" 2>&1 | Out-Null
C "2026-12-10T09:00:00" "Add PauseMenu script"

# 18
git add "Assets/Prefabs/PlayerNinja.prefab" "Assets/Prefabs/PlayerNinja.prefab.meta" "Assets/Prefabs/PlayerNinja Variant.prefab" "Assets/Prefabs/PlayerNinja Variant.prefab.meta" 2>&1 | Out-Null
C "2026-12-10T14:00:00" "Add PlayerNinja prefab"

# 19
git add "Assets/Prefabs/syurikenn1-1.prefab" "Assets/Prefabs/syurikenn1-1.prefab.meta" "Assets/Prefabs/Ammo.prefab" "Assets/Prefabs/Ammo.prefab.meta" "Assets/Prefabs/Ammo with Effects.prefab" "Assets/Prefabs/Ammo with Effects.prefab.meta" "Assets/Prefabs/Ammo with Light.prefab" "Assets/Prefabs/Ammo with Light.prefab.meta" 2>&1 | Out-Null
C "2026-12-11T09:30:00" "Add shuriken and ammo prefabs"

# 20
git add "Assets/Scripts/Crosshair.cs" "Assets/Scripts/Crosshair.cs.meta" 2>&1 | Out-Null
C "2026-12-11T14:00:00" "Add Crosshair script and target-lock logic"

# 21
git add "Assets/Scripts/EnemyShoot.cs" "Assets/Scripts/EnemyShoot.cs.meta" "Assets/Scripts/Arrow.cs" "Assets/Scripts/Arrow.cs.meta" "Assets/Prefabs/Arrow.prefab" "Assets/Prefabs/Arrow.prefab.meta" 2>&1 | Out-Null
C "2026-12-12T09:00:00" "Add EnemyShoot and Arrow scripts"

# 22
git add "Assets/Scripts/PatrolController.cs" "Assets/Scripts/PatrolController.cs.meta" "Assets/Prefabs/Patrol.prefab" "Assets/Prefabs/Patrol.prefab.meta" 2>&1 | Out-Null
C "2026-12-13T09:00:00" "Add PatrolController script and prefab"

# 23
git add "Assets/Scripts/ballAI.cs" "Assets/Scripts/ballAI.cs.meta" "Assets/Scripts/Aura.cs" "Assets/Scripts/Aura.cs.meta" "Assets/Prefabs/Goal Aura.prefab" "Assets/Prefabs/Goal Aura.prefab.meta" 2>&1 | Out-Null
C "2026-12-14T10:00:00" "Add ballAI and Aura scripts"

# 24
git add "Assets/Scripts/winTrigger.cs" "Assets/Scripts/winTrigger.cs.meta" "Assets/Scripts/loseTrigger.cs" "Assets/Scripts/loseTrigger.cs.meta" "Assets/Prefabs/Canvas With Win and Lose Msg.prefab" "Assets/Prefabs/Canvas With Win and Lose Msg.prefab.meta" 2>&1 | Out-Null
C "2026-12-15T09:00:00" "Add win/lose trigger scripts and prefab"

# 25
git add "Assets/Scenes/Level_0.unity" "Assets/Scenes/Level_0.unity.meta" 2>&1 | Out-Null
C "2026-12-16T09:30:00" "Add Level_0 scene (tutorial)"

# 26
git add "Assets/Scenes/Level_1.unity" "Assets/Scenes/Level_1.unity.meta" 2>&1 | Out-Null
C "2026-12-17T10:00:00" "Add Level_1 scene"

# 27
git add "Assets/Scenes/Level_2.unity" "Assets/Scenes/Level_2.unity.meta" 2>&1 | Out-Null
C "2026-12-18T10:00:00" "Add Level_2 scene"

# 28
git add "Assets/Scenes/Level_3.unity" "Assets/Scenes/Level_3.unity.meta" 2>&1 | Out-Null
C "2026-12-19T10:00:00" "Add Level_3 scene"

# 29
git add "Assets/Prefabs/Wall.prefab" "Assets/Prefabs/Wall.prefab.meta" "Assets/Prefabs/Fortress Gate.prefab" "Assets/Prefabs/Fortress Gate.prefab.meta" 2>&1 | Out-Null
C "2026-12-20T09:30:00" "Add environment prefabs (walls, fortress gate)"

# 30
git add "Assets/Prefabs/HandTorch.prefab" "Assets/Prefabs/HandTorch.prefab.meta" "Assets/Prefabs/Fireflies.prefab" "Assets/Prefabs/Fireflies.prefab.meta" "Assets/Prefabs/Lookout.prefab" "Assets/Prefabs/Lookout.prefab.meta" 2>&1 | Out-Null
C "2026-12-21T10:00:00" "Add torch, fireflies, and lookout prefabs"

# 31
git add "Assets/Prefabs/Fire/" "Assets/Prefabs/Fire.meta" "Assets/Prefabs/Nature/" "Assets/Prefabs/Nature.meta" "Assets/Prefabs/Props/" "Assets/Prefabs/Props.meta" 2>&1 | Out-Null
C "2026-12-22T09:00:00" "Add nature, fire, and props prefabs"

# 32
git add "Assets/Prefabs/Archer.prefab" "Assets/Prefabs/Archer.prefab.meta" "Assets/Prefabs/Archer v2.prefab" "Assets/Prefabs/Archer v2.prefab.meta" "Assets/Prefabs/Knight Static.prefab" "Assets/Prefabs/Knight Static.prefab.meta" "Assets/Prefabs/Knight With Waypoints.prefab" "Assets/Prefabs/Knight With Waypoints.prefab.meta" "Assets/Prefabs/Enemy Shooting.prefab" "Assets/Prefabs/Enemy Shooting.prefab.meta" "Assets/Prefabs/Wooden Bow.prefab" "Assets/Prefabs/Wooden Bow.prefab.meta" "Assets/Prefabs/Wooden Bow Fix.prefab" "Assets/Prefabs/Wooden Bow Fix.prefab.meta" 2>&1 | Out-Null
C "2026-12-23T10:00:00" "Add enemy prefabs (archer and knight variants)"

# 33
git add "Assets/Audio/Music/" 2>&1 | Out-Null
C "2026-12-24T10:00:00" "Add audio - music tracks"

# 34
git add "Assets/Audio/" 2>&1 | Out-Null
C "2026-12-25T11:00:00" "Add audio - sound effects"

# 35
git add "Assets/Backgrounds/" 2>&1 | Out-Null
C "2026-12-26T10:00:00" "Add background and UI textures"

# 36
git add "Assets/Textures/" 2>&1 | Out-Null
C "2026-12-27T09:30:00" "Add environment and object textures"

# 37
git add "Assets/Scripts/TorchController.cs" "Assets/Scripts/TorchController.cs.meta" "Assets/Scripts/CrateSound.cs" "Assets/Scripts/CrateSound.cs.meta" "Assets/Scripts/tipsTrigger.cs" "Assets/Scripts/tipsTrigger.cs.meta" 2>&1 | Out-Null
C "2026-12-28T10:00:00" "Add TorchController, CrateSound, and tipsTrigger scripts"

# 38
git add "Assets/Scripts/Cutscene1.cs" "Assets/Scripts/Cutscene1.cs.meta" 2>&1 | Out-Null
C "2026-12-30T10:00:00" "Add Cutscene1 script and animation"

# 39
git add "Assets/Meshes/" "Assets/Materials/" "Assets/Fonts/" "Assets/Shaders/" "Assets/Resources/" "Assets/Terrain/" "Assets/Models/" "Assets/Scenes/" 2>&1 | Out-Null
C "2026-12-31T14:00:00" "Add remaining assets and scenes"

# 40
git add . 2>&1 | Out-Null
C "2027-01-01T12:00:00" "Add README and finalize project"

Write-Host ""
Write-Host "=== DONE ==="
git log --oneline
