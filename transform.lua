function cb_transform(tag, timestamp, record)
    local new_record = {}
    local main_data = {}
    local count = 0
    
    -- We only care about the MainBarCode captured from the first line
    local base_id = record["MainBarCode"] or "MT6112533306"

    -- We manually create the children under main_data
    -- If your log has multiple barcodes in the header, we loop here.
    -- If it's just one, we create barcode1.
    
    count = 1
    main_data["barcode1"] = {
        ["stage_name"]  = "SPI Bottom",
        ["part_no"]     = "701-1-05081",
        ["serial_no"]   = base_id,
        ["operator_id"] = record["UserName"] or "DEFECT",
        ["status"]      = (record["Result"] == "PASS"),
        ["details"]     = {
            ["StartTime"] = record["StartTime"] or "23:06:39",
            ["EndTime"]   = record["EndTime"] or "23:06:46",
            ["filepath"]  = "D:\\ASMProcessLensExport\\MES\\" .. base_id .. ".json"
        }
    }

    -- FINAL STRUCTURE
    new_record["main_data"]    = main_data
    new_record["QUEUE"]        = "line_14_que"
    new_record["ourpcbindex"]  = record["PCBIndex"] or "1352853"
    new_record["barcodecount"] = count

    -- Return 2 drops all other lines/data and keeps ONLY this clean JSON
    return 2, timestamp, new_record
end