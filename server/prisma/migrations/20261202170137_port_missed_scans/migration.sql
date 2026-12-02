-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_DevicePort" (
    "mac" TEXT NOT NULL,
    "port" INTEGER NOT NULL,
    "service" TEXT,
    "detail" TEXT,
    "missed" INTEGER NOT NULL DEFAULT 0,

    PRIMARY KEY ("mac", "port"),
    CONSTRAINT "DevicePort_mac_fkey" FOREIGN KEY ("mac") REFERENCES "Device" ("mac") ON DELETE CASCADE ON UPDATE CASCADE
);
INSERT INTO "new_DevicePort" ("detail", "mac", "port", "service") SELECT "detail", "mac", "port", "service" FROM "DevicePort";
DROP TABLE "DevicePort";
ALTER TABLE "new_DevicePort" RENAME TO "DevicePort";
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;
