import SslServerPinning from './NativeSslServerPinning';

// export function multiply(a: number, b: number): number {
//   return SslServerPinning.multiply(a, b);
// }

export const fetch = (url: string, configs: Object) => {
  return SslServerPinning.fetch(url, configs) as Promise<any>;
};

export const fetchCertAsync = (options: Object) => {
  return SslServerPinning.fetchCertAsync(options) as Promise<boolean>;
};

export default {
  fetch,
  fetchCertAsync,
};
