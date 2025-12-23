[DefaultOutputDestinationSettings = [DestinationDefinition = [Kind = "Reference", QueryName = "DefaultDestination", IsNewTarget = true], UpdateMethod = [Kind = "Append"], DestinationTypeSettings = [Kind = "Table"]], StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared DefaultDestination = Fabric.Warehouse([CreateNavigationProperties = false]){[workspaceId = "5f4f269f-2437-4e95-99b8-d8d47460449a"]}[Data]{[warehouseId = "ea31379a-c83a-4bd5-9f0a-e1f1e1129d3a"]}[Data];
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "customers_1 csv_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "CustomerID", DestinationColumnName = "CustomerID"], [SourceColumnName = "Location", DestinationColumnName = "Location"], [SourceColumnName = "FirstName", DestinationColumnName = "FirstName"], [SourceColumnName = "LastName", DestinationColumnName = "LastName"], [SourceColumnName = "FullName", DestinationColumnName = "FullName"]}], DynamicSchema = false, UpdateMethod = [Kind = "Replace"], TypeSettings = [Kind = "Table"]]]}]
shared #"customers_1 csv" = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "5f4f269f-2437-4e95-99b8-d8d47460449a"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "ff0b70c9-f15d-45a2-bf0c-0c8216806148"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "raw data"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "customers_1.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 4", [Delimiter = ",", Columns = 4, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"CustomerID", Int64.Type}, {"Location", type text}, {"FirstName", type text}, {"LastName", type text}}),
  #"Appended query" = Table.Combine({#"Changed column type", #"customers_2 csv"}),
  #"Removed duplicates" = Table.Distinct(#"Appended query", {"CustomerID"}),
  #"Added custom" = Table.AddColumn(#"Removed duplicates", "FullName", each [FirstName]&" "&[LastName]),
  #"Changed column type 1" = Table.TransformColumnTypes(#"Added custom", {{"FullName", type text}})
in
  #"Changed column type 1";
[BindToDefaultDestination = true]
shared #"customers_2 csv" = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "5f4f269f-2437-4e95-99b8-d8d47460449a"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "ff0b70c9-f15d-45a2-bf0c-0c8216806148"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "raw data"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "customers_2.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 4", [Delimiter = ",", Columns = 4, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"CustomerID", Int64.Type}, {"Location", type text}, {"FirstName", type text}, {"LastName", type text}})
in
  #"Changed column type";
shared #"customers_1 csv_DataDestination" = let
  Pattern = Fabric.Warehouse([HierarchicalNavigation = null, CreateNavigationProperties = false]),
  Navigation_1 = Pattern{[workspaceId = "5f4f269f-2437-4e95-99b8-d8d47460449a"]}[Data],
  Navigation_2 = Navigation_1{[warehouseId = "ea31379a-c83a-4bd5-9f0a-e1f1e1129d3a"]}[Data],
  TableNavigation = Navigation_2{[Item = "DimCustomer", Schema = "dbo"]}?[Data]?
in
  TableNavigation;
