/**
 * Profile Module - React Native Sub Module
 * Entry point for Profile module
 */

import { AppRegistry } from 'react-native';
import ProfileScreen from './src/screens/ProfileScreen';
import { name as appName } from './app.json';

AppRegistry.registerComponent(appName, () => ProfileScreen);

// Export for Flutter bridge
export { default as ProfileScreen } from './src/screens/ProfileScreen';

