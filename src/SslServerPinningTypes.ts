type HttpMethod =
  | 'GET'
  | 'POST'
  | 'PUT'
  | 'DELETE'
  | 'PATCH'
  | 'HEAD'
  | 'OPTIONS'
  | 'TRACE'
  | 'CONNECT';

export type FetchConfigs = {
  method?: HttpMethod;
  body?: string | object;
  parameters?: object;
  headers?: object;
};
