import { Config } from "@remotion/cli/config";
import fs from "node:fs";

Config.setRspack(true);
Config.setVideoImageFormat("jpeg");
Config.setOverwriteOutput(true);
Config.setChromiumOpenGlRenderer("angle");
// Optional: $BROWSER_EXECUTABLE overrides the browser (Remotion downloads its own Chrome Headless Shell otherwise).
if (process.env.BROWSER_EXECUTABLE && fs.existsSync(process.env.BROWSER_EXECUTABLE)) Config.setBrowserExecutable(process.env.BROWSER_EXECUTABLE);
