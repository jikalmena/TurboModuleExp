import {Text, View} from 'react-native';
import NativeModuleFoo from './specs/NativeModuleFoo';

const App = () => {
  return (
    <View style={{flex: 1, alignItems: 'center', justifyContent: 'center'}}>
      <Text style={{fontSize: 48, textAlign: 'center'}}>
        {'Hello from ' + NativeModuleFoo.foo('NativeModuleFoo')}
      </Text>
    </View>
  );
};
export default App;
