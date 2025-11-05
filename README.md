# LcdPkgPicker (Simpl+ Helper)

## Purpose

This module inspects a folder and returns the name of a **single file** within that folder.

It is designed for use with **Crestron Device Driver Wrappers** within **Simpl Windows**.

The intent is to simplify commissioning:
- Commissioning engineers can create multiple driver folders.
- Each folder should contain **exactly one** driver file.
- The module will return the filename and location of that file.
- The path is then passed into the Crestron Device Driver Wrapper, allowing drivers to be **dynamically loaded** into a system.

The Crestron Device Drivers Wrappers all require the compiled pkg file to not be renamed.

So when replacing with another driver the filename and location must be passed in runtime.

---

## How It Works

1. You give the module a directory path.
2. The module looks inside the folder:
    - If exactly one file is found → it returns the full filename.
    - If no files are found → it reports that no file exists.
    - If more than one file is found → it reports that the folder is ambiguous.
    - If the folder doesn’t exist → it reports that as well.
3. On error cases, the module also writes helpful messages to the **Simpl Windows console** and **Error Log**.

---

## Typical Use Case

- You maintain a folder structure like this:

Drivers
* Room1
  * Display
    * FlatPanelDisplay_LG_65UV340C_Serial.pkg
* Room2
   * Display
      * FlatPanelDisplay_LG_65UV340C_Serial.pkg

- Each folder contains one driver file.
- Your Simpl+ logic calls **LcdPkgPicker** with the folder path (e.g. `\User\Drivers\Lighting`).
- The returned file path (`\User\Drivers\Lighting\LightingDriver.pkg`) is passed to the **Crestron Device Driver Wrapper**.
- The wrapper then loads the driver dynamically.

This allows engineers to update or swap drivers simply by replacing the file in the correct folder — no code changes needed.

---

## Example Workflow in Simpl Windows

1. **Provide Path** → Commissioning engineer sets the directory for the driver.
2. **Get File** → LcdPkgPicker returns the single file in that directory.
3. **Pass to Wrapper** → The filename is sent to the Crestron Device Driver Wrapper module.
4. **Driver Loads** → The driver is loaded into the system automatically.

---

## Error Handling

If something goes wrong, the module will:
- Print a clear message to the **console**.
- Record a notice in the **Error Log**.
- Return `"File Not Found"` instead of a file path.

This ensures that engineers can immediately see why a driver did not load.

---

## Benefits

- **Dynamic driver loading** without editing Simpl+ code.
- **Simpler commissioning** — engineers just drop drivers into folders.
- **Reduced errors** — ensures that each driver folder only contains one file.
- **Logs issues** clearly for troubleshooting.

---

## Notes

- The module does not filter by extension. Any single file will be returned.
- If you need to enforce `.pkg` or another extension, ensure that only those files are placed in the driver folders.
- Folder naming and structure is flexible, but consistency makes commissioning smoother.

---
