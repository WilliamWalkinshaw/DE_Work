CREATE TABLE [dbo].[etl_control] (
    [control_id]                INT           IDENTITY (1, 1) NOT NULL,
    [source_table]              VARCHAR (1)   NOT NULL,
    [target_table]              VARCHAR (1)   NOT NULL,
    [target_layer]              VARCHAR (1)   NOT NULL,
    [load_type]                 VARCHAR (1)   NULL,
    [processing_order]          INT           NOT NULL,
    [watermark_column]          VARCHAR (1)   NULL,
    [last_successful_watermark] DATETIME2 (7) NULL,
    [last_successful_batch_id]  VARCHAR (1)   NULL,
    [last_success_at]           DATETIME2 (7) NULL,
    [is_active]                 BIT           NOT NULL,
    [created_at]                DATETIME2 (7) DEFAULT (sysutcdatetime()) NOT NULL,
    [updated_at]                DATETIME2 (7) NOT NULL
);


GO

