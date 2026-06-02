file = "nil";

C = readcell(file, "TextType", "string");

headers = string(C(1,:));

% Usually data starts on row 2.
% Change this to 3 if your CSV has an extra type row.
dataStartRow = 2;

nilValues = ["", "nil", "null", "none", "nan", "missing", "n/a", "na"];

for r = dataStartRow:size(C,1)
    for c = 1:size(C,2)

        val = C{r,c};

        % Convert whatever is in the cell into a string safely
        if ismissing(val)
            continue
        elseif isnumeric(val)
            if isnan(val)
                continue
            end
            valStr = string(val);
        elseif isdatetime(val) || isduration(val)
            valStr = string(val);
        else
            valStr = string(val);
        end

        % Trim spaces and compare lowercase
        cleanVal = lower(strtrim(valStr));

        % Skip nil / empty values
        if any(cleanVal == nilValues)
            continue
        end

        % Skip empty headers just in case
        header = strtrim(headers(c));
        if header == "" || ismissing(header)
            header = "Column_" + c;
        end

        fprintf("row %d | %s = %s\n", r, header, valStr);
    end
end