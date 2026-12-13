CREATE TABLE [dbo].[etl_execution_log] (
    [execution_id]    BIGINT         IDENTITY (1, 1) NOT NULL,
    [batch_id]        VARCHAR (100)  NOT NULL,
    [pipeline_run_id] VARCHAR (100)  NOT NULL,
    [source_table]    VARCHAR (200)  NOT NULL,
    [target_table]    VARCHAR (200)  NOT NULL,
    [load_type]       VARCHAR (20)   NOT NULL,
    [start_time]      DATETIME2 (6)  NOT NULL,
    [end_time]        DATETIME2 (6)  NULL,
    [status]          VARCHAR (20)   NOT NULL,
    [rows_extracted]  BIGINT         NULL,
    [rows_written]    BIGINT         NULL,
    [last_watermark]  DATETIME2 (6)  NULL,
    [new_watermark]   DATETIME2 (6)  NULL,
    [error_message]   VARCHAR (4000) NULL,
    [retry_count]     INT            NULL,
    [layer_name]      VARCHAR (20)   NULL,
    [pipeline_name]   VARCHAR (200)  NULL,
    [rows_rejected]   BIGINT         NULL
);


GO

