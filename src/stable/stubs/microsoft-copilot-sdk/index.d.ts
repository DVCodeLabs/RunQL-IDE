/*---------------------------------------------------------------------------------------------
 *  RunQL: Stub type declarations for @microsoft/copilot-sdk.
 *
 *  The real package is not available outside Microsoft's internal registries.
 *  Since the 52 patch removes CopilotAgent/ClaudeAgent registration, the SDK
 *  is never loaded at runtime.  These declarations let the remaining
 *  agent-host source files compile without the real package installed.
 *--------------------------------------------------------------------------------------------*/

// ---- Classes / constructors (value imports) ------------------------------------

export declare class CopilotClient {
	constructor(...args: any[]);
	[key: string]: any;
}

export declare class RuntimeConnection {
	constructor(...args: any[]);
	[key: string]: any;
}

export declare class CopilotRequestHandler {
	constructor(...args: any[]);
	[key: string]: any;
}

export declare class ToolSet {
	constructor(...args: any[]);
	[key: string]: any;
}

export declare class SpawnedStdioRuntimeConnection {
	constructor(...args: any[]);
	[key: string]: any;
}

// ---- Functions (value imports) -------------------------------------------------

export declare function approveAll(...args: any[]): any;
export declare function createAttributedPermissionResult(...args: any[]): any;
export declare function createAttributedResult(...args: any[]): any;
export declare function defineTool(...args: any[]): any;

// ---- Interfaces ----------------------------------------------------------------

export interface AssistantMessageToolRequest { [key: string]: any; }
export interface Attachment { [key: string]: any; }
export interface AttributedPermissionResult { [key: string]: any; }
export interface BinaryAssetData { [key: string]: any; }
export interface ConnectorStatus { [key: string]: any; }
export interface CopilotClientOptions { [key: string]: any; }
export interface CopilotExpAssignmentResponse { [key: string]: any; }
export interface CopilotRequestContext { [key: string]: any; }
export interface CopilotSession { [key: string]: any; }
export interface CreateSessionOptions { [key: string]: any; }
export interface CurrentToolMetadata { [key: string]: any; }
export interface CustomAgentConfig { [key: string]: any; }
export interface ElicitationContext { [key: string]: any; }
export interface ElicitationSchema { [key: string]: any; }
export interface ElicitationSchemaField { [key: string]: any; }
export interface EntraAuthOptions { [key: string]: any; }
export interface EntraTokenProviderArgs { [key: string]: any; }
export interface EntraTokenProviderResult { [key: string]: any; }
export interface ExitPlanModeCompletedData { [key: string]: any; }
export interface ExitPlanModeRequest { [key: string]: any; }
export interface ExitPlanModeResult { [key: string]: any; }
export interface GitHubTelemetryNotification { [key: string]: any; }
export interface InstallationConfirmationHandler { [key: string]: any; }
export interface InstallationConfirmationRequest { [key: string]: any; }
export interface MCPServerConfig { [key: string]: any; }
export interface MCPStdioServerConfig { [key: string]: any; }
export interface ManagedSettingsPermissions { [key: string]: any; }
export interface McpInstallationReview { [key: string]: any; }
export interface MessageOptions { [key: string]: any; }
export interface ModelCapabilitiesOverride { [key: string]: any; }
export interface NamedProviderConfig { [key: string]: any; }
export interface NetworkAuthenticateBasicRequest { [key: string]: any; }
export interface NetworkAuthenticateBasicResult { [key: string]: any; }
export interface NetworkConfig { [key: string]: any; }
export interface PermissionHandler { [key: string]: any; }
export interface PermissionRequest { [key: string]: any; }
export interface PermissionRequestResult { [key: string]: any; }
export interface PermissionResult { [key: string]: any; }
export interface ProviderModelConfig { [key: string]: any; }
export interface ResumeSessionOptions { [key: string]: any; }
export interface SectionOverride { [key: string]: any; }
export interface SessionEvent { [key: string]: any; }
export interface SessionEventPayload { [key: string]: any; }
export interface SessionFsConfig { [key: string]: any; }
export interface SessionFsFileInfo { [key: string]: any; }
export interface SessionFsProvider { [key: string]: any; }
export interface SessionHooks { [key: string]: any; }
export interface SessionMetadata { [key: string]: any; }
export interface SkillInvokedData { [key: string]: any; }
export interface SkillProvider { [key: string]: any; }
export interface SystemMessageConfig { [key: string]: any; }
export interface SystemMessageSection { [key: string]: any; }
export interface SystemNotification { [key: string]: any; }
export interface TelemetryConfig { [key: string]: any; }
export interface Tool { [key: string]: any; }
export interface ToolExecutionCompleteContent { [key: string]: any; }
export interface ToolExecutionCompleteContentResource { [key: string]: any; }
export interface ToolExecutionCompleteContentShellExit { [key: string]: any; }
export interface ToolExecutionCompleteData { [key: string]: any; }
export interface ToolExecutionCompleteResult { [key: string]: any; }
export interface ToolExecutionStartToolDescription { [key: string]: any; }
export interface ToolInvocation { [key: string]: any; }
export interface ToolResultObject { [key: string]: any; }
export interface TypedSessionEventHandler { [key: string]: any; }

// ---- Type aliases --------------------------------------------------------------

export type ContextTier = any;
export type ElicitationFieldValue = any;
export type ElicitationHandlerResult = any;
export type ElicitationResult = any;
export type EntraTokenProvider = any;
export type GitHubTokenProvider = any;
export type JsonValue = any;
export type McpServerStatus = any;
export type McpSkillOrigin = any;
export type MessageSource = any;
export type PermissionDecisionSource = any;
export type PermissionMode = any;
export type SessionEventHandler = any;
export type SessionEventType = any;
export type SessionMode = any;
export type Verbosity = any;
