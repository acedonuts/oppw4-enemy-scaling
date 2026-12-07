local mp = require("oppw4_modkit")
if mp.patch == nil then
  error("enemy_scaling: this oppw4_modkit has no patch(); install oppw4_modkit 0.6.0 or later")
end
mp.patch("edits.toml")
print("enemy_scaling: edits queued from edits.toml")
