import { type Feature, FeatureShortTextInput } from '../base';

// const name must match phone_preferences.dm savefile_key name or else badness

export const phone_contact_name: Feature<string> = {
  name: 'Phone Contact Name',
  description:
    "Your display name for your phone contact. Blank uses your character's name.",
  component: FeatureShortTextInput,
};
