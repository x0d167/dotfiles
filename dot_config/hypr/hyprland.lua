-- # Refer to the wiki for more information.
-- # https://wiki.hyprland.org/config/ring/
--
-- # Please note not all available settings / options are set here.
-- # For a full list, see the wiki
--

-------------------
---- AUTOSTART ----
-------------------

require("config/autostart")

------------------
---- MONITORS ----
------------------

-- See https://wiki.hyprland.org/config/ring/Monitors/

require("config/monitors")

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hyprland.org/config/ring/Environment-variables/
require("config/env")

-----------------------
---- LOOK AND FEEL ----
-----------------------

require("config/appearance")

---------------
---- INPUT ----
---------------
require("config/input")

---------------------
---- KEYBINDINGS ----
---------------------
-- See https://wiki.hyprland.org/config/ring/Keywords/
require("config/binds")

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/config/ring/Basics/Window-Rules/
-- and https://wiki.hypr.land/config/ring/Basics/Workspace-Rules/

require("config/rules")

-- For Noctalia Color templates
require("noctalia").apply_theme()
