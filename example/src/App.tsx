import { useEffect, useState } from 'react';
import { Text, View, StyleSheet } from 'react-native';
import SSLServerPinning from 'react-native-ssl-server-pinning';

export default function App() {
  const [certResult, setCertResult] = useState(false);
  const [httpResult, setHttpResult] = useState<any>(null);

  // const fetchCert = async () => {
  //   const result = await SSLServerPinning.fetchCertAsync({});
  //   setCertResult(result);
  // };

  const fetchTest = async () => {
    try {
      const cerRes = await SSLServerPinning.fetchCertAsync({});
      setCertResult(cerRes);
      const res = await SSLServerPinning.fetch(
        'https://localhost:3000/helloworld',
        {}
      );
      console.log('res', res);
      setHttpResult(res);
    } catch (err) {}
  };

  useEffect(() => {
    // fetchCert();
    fetchTest();
  }, []);

  return (
    <View style={styles.container}>
      <Text>{`Cert Result: ${certResult}`}</Text>
      <Text>{`Http Result: ${JSON.stringify(httpResult)}`}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
});
