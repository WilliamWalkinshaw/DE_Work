CREATE TABLE [dbo].[ETL_Column_Control] (
    [column_control_id] BIGINT        IDENTITY (1, 1) NOT NULL,
    [control_id]        BIGINT        NOT NULL,
    [column_name]       VARCHAR (200) NOT NULL,
    [is_included]       BIT           NOT NULL,
    [is_watermark]      BIT           NOT NULL,
    [column_order]      INT           NOT NULL,
    [created_at]        DATETIME2 (6) NOT NULL
);


GO

