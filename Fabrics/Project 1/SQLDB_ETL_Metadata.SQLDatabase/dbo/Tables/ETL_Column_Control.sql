CREATE TABLE [dbo].[ETL_Column_Control] (
    [column_control_id] BIGINT        IDENTITY (1, 1) NOT NULL,
    [control_id]        INT           NOT NULL,
    [column_name]       VARCHAR (255) NOT NULL,
    [is_included]       BIT           DEFAULT ((1)) NOT NULL,
    [is_watermark]      BIT           DEFAULT ((0)) NOT NULL,
    [column_order]      INT           NOT NULL,
    [created_at]        DATETIME2 (7) DEFAULT (sysutcdatetime()) NULL,
    PRIMARY KEY CLUSTERED ([column_control_id] ASC)
);


GO

