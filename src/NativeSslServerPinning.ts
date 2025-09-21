import { TurboModuleRegistry, type TurboModule } from 'react-native';

export interface Spec extends TurboModule {
  fetchCertAsync: (options: Object) => Promise<Boolean>;
  fetch: (url: string, configs: Object) => Promise<any>;
}

export default TurboModuleRegistry.getEnforcing<Spec>('SslServerPinning');
