file = "nil";

lines = readlines(file);

headerRow = 2;      % row with real column names
dataStartRow = 3;   % row with actual data values

headers = split(lines(headerRow), ",").';
values  = split(lines(dataStartRow), ",").';

nilValues = ["", "nil", "null", "none", "nan", "na", "n/a"];

outColumn = strings(0,1);
outValue  = strings(0,1);

for c = 1:numel(values)

    val = strtrim(values(c));

    if val == "" || any(lower(val) == nilValues)
        continue
    end

    if c <= numel(headers)
        colName = strtrim(headers(c));
    else
        colName = "Column_" + c;
    end

    if colName == "" || ismissing(colName)
        colName = "Column_" + c;
    end

    outColumn(end+1,1) = colName;
    outValue(end+1,1)  = val;
end

result = table(outColumn, outValue, ...
    'VariableNames', {'ColumnName', 'Value'});

disp(result)
