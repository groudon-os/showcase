-- Showcase.app controller (Kahlua Lua 5.5)

local interactions = 0
local pages = { "page-controls", "page-inputs", "page-typography", "page-icons" }
local nav_ids = { "nav-controls", "nav-inputs", "nav-typography", "nav-icons" }
local densities = { "Compact", "Comfortable", "Spacious" }

local function record_event(msg)
    interactions = interactions + 1
    ui_set_text("status-event", msg)
    ui_set_text("status-count", tostring(interactions) .. " interactions")
end

local function select_page(idx)
    local page = pages[idx + 1]
    if page == nil then
        return
    end
    ui_set_active("main-stack", page)
    ui_set_value("section-tabs", idx)
    for i = 1, 4 do
        ui_set_checked(nav_ids[i], (i - 1) == idx)
    end
end

function on_tab_change(idx)
    select_page(idx)
    record_event("Tab " .. tostring(idx + 1))
end

function on_nav_controls()
    select_page(0)
    record_event("Page: Controls")
end

function on_nav_inputs()
    select_page(1)
    record_event("Page: Inputs")
end

function on_nav_typography()
    select_page(2)
    record_event("Page: Typography")
end

function on_nav_icons()
    select_page(3)
    record_event("Page: Icons")
end

function on_search(text)
    if text == "" then
        record_event("Filter cleared")
    else
        record_event("Filter: " .. text)
    end
end

function on_show_toast()
    record_event("Toast shown")
    ui_show_toast("Milotic Showcase — 0% idle CPU & linear-light GVEC!")
end

function on_btn_standard()
    record_event("Standard button")
end

function on_btn_flat()
    record_event("Flat button")
end

function on_btn_suggested()
    record_event("Suggested action")
    ui_show_toast("Suggested primary action triggered")
end

function on_btn_destructive()
    record_event("Destructive action")
    ui_show_toast("Destructive action requires confirmation")
end

function on_btn_save()
    record_event("Saved copy")
    ui_show_toast("Copy saved cleanly")
end

function on_align_left()
    ui_set_text("align-status", "Aligned: Left")
    record_event("Align Left")
end

function on_align_center()
    ui_set_text("align-status", "Aligned: Center")
    record_event("Align Center")
end

function on_align_right()
    ui_set_text("align-status", "Aligned: Right")
    record_event("Align Right")
end

function on_switch_toggle(checked)
    if checked then
        ui_set_text("switch-status", "ON")
        record_event("Switch ON")
    else
        ui_set_text("switch-status", "OFF")
        record_event("Switch OFF")
    end
end

function on_check_toggle(checked, id)
    local state = "unchecked"
    if checked then
        state = "checked"
    end
    record_event(id .. ": " .. state)
end

function on_radio_toggle(checked, id)
    record_event("Radio: " .. id)
end

function on_slider_change(val)
    ui_set_text("slider-readout", tostring(val) .. "%")
    ui_set_value("demo-progress", val * 10)
    record_event("Slider " .. tostring(val) .. "%")
end

function on_spin_change(val)
    record_event("Spin " .. tostring(val))
end

function on_text_input(text)
    if text == "" then
        ui_set_text("text-echo", "Live value: (empty)")
    else
        ui_set_text("text-echo", "Live value: " .. text)
    end
    record_event("Typing...")
end

function on_text_submit(text)
    record_event("Submitted text")
    ui_show_toast("Submitted: " .. text)
end

function on_density_change(idx)
    local name = densities[idx + 1] or "Comfortable"
    ui_set_text("density-label", "Layout density: " .. name)
    record_event("Density: " .. name)
end

function on_demo_menu()
    record_event("Opened Context Menu")
    ui_show_menu(300, 260, {
        { id = "open", label = "Open File...", icon = "document-open-symbolic", accel = "Ctrl+O" },
        { id = "copy", label = "Copy Sample Text", icon = "edit-copy-symbolic", accel = "Ctrl+C" },
        { separator = true },
        { id = "disabled", label = "Unavailable Action", disabled = true },
        { id = "reset", label = "Reset Counter", icon = "window-close-symbolic", accel = "Del", destructive = true }
    }, "on_menu_choice")
end

function on_menu_choice(id)
    if id == "open" then
        on_demo_chooser()
    elseif id == "copy" then
        on_demo_copy()
    elseif id == "reset" then
        on_demo_dialog()
    else
        ui_set_text("dialog-status", "Menu selected: " .. tostring(id))
        record_event("Menu: " .. tostring(id))
    end
end

function on_demo_dialog()
    record_event("Opened MessageDialog")
    ui_show_dialog({
        title = "Reset Showcase Counter?",
        body = "This confirms the Granite MessageDialog with a clear destructive action verb and Escape/Cancel dismissal.",
        icon = "dialog-warning-symbolic",
        cancel_label = "Cancel",
        confirm_label = "Reset Counter",
        destructive = true,
        on_confirm = "on_dialog_confirmed"
    })
end

function on_dialog_confirmed()
    interactions = 0
    ui_set_text("status-event", "Counter reset")
    ui_set_text("status-count", "0 interactions")
    ui_set_text("dialog-status", "Confirmed: counter reset to 0")
    ui_show_toast("Interaction counter reset")
end

function on_demo_chooser()
    record_event("Opened File Chooser")
    ui_show_file_chooser("open", "/", "notes.txt", "on_file_chosen")
end

function on_file_chosen(path)
    if path ~= nil then
        ui_set_text("dialog-status", "Chosen file: " .. tostring(path))
        record_event("File: " .. tostring(path))
        ui_show_toast("Selected: " .. tostring(path))
    else
        ui_set_text("dialog-status", "File chooser cancelled")
        record_event("Chooser cancelled")
    end
end

function on_demo_copy()
    ui_clipboard_copy("Hello from Milotic Showcase!")
    ui_set_text("dialog-status", "Copied sample text to clipboard")
    record_event("Clipboard Copy")
    ui_show_toast("Copied to system clipboard")
end

function on_demo_paste()
    ui_clipboard_paste()
    record_event("Clipboard Paste")
end

function on_clipboard_data(text)
    if text == nil or text == "" then
        ui_set_text("dialog-status", "Clipboard is empty")
    else
        ui_set_text("dialog-status", "Clipboard: " .. tostring(text))
        ui_show_toast("Pasted: " .. tostring(text))
    end
end
