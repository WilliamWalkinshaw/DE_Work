CREATE TABLE [etl].[etl_control] (
    [control_id]                INT            IDENTITY (1, 1) NOT NULL,
    [source_name]               VARCHAR (100)  NOT NULL,
    [source_type]               VARCHAR (30)   NOT NULL,
    [source_url]                VARCHAR (2048) NULL,
    [page_size]                 INT            NULL,
    [target_table]              VARCHAR (128)  NOT NULL,
    [target_layer]              VARCHAR (30)   NOT NULL,
    [load_type]                 VARCHAR (30)   NULL,
    [processing_order]          INT            NOT NULL,
    [watermark_column]          VARCHAR (30)   NULL,
    [last_successful_watermark] DATETIME2 (7)  NULL,
    [last_successful_batch_id]  VARCHAR (60)   NULL,
    [last_success_at]           DATETIME2 (7)  NULL,
    [is_active]                 BIT            NOT NULL,
    [created_at]                DATETIME2 (7)  DEFAULT (sysutcdatetime()) NOT NULL,
    [updated_at]                DATETIME2 (7)  NOT NULL
);


GO

