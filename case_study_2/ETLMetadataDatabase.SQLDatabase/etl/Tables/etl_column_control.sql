CREATE TABLE [etl].[etl_column_control] (
    [column_control_id] BIGINT        IDENTITY (1, 1) NOT NULL,
    [control_id]        INT           NOT NULL,
    [column_name]       VARCHAR (128) NOT NULL,
    [is_included]       BIT           CONSTRAINT [DF_etl_column_control_is_included] DEFAULT ((1)) NOT NULL,
    [is_watermark]      BIT           CONSTRAINT [DF_etl_column_control_is_watermark] DEFAULT ((0)) NOT NULL,
    [column_order]      INT           NOT NULL,
    [created_at]        DATETIME2 (7) CONSTRAINT [DF_etl_column_control_created_at] DEFAULT (sysutcdatetime()) NULL,
    CONSTRAINT [PK_etl_column_control] PRIMARY KEY CLUSTERED ([column_control_id] ASC)
);


GO

