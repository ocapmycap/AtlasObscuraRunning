# **Atlas Obscura Running Routes Prototype**

## **Product Summary**

Design a lightweight iOS mobile app prototype for Atlas Obscura called:

Start From Here

The app helps traveling runners generate a running loop from their current location and discover interesting places along the route.

The tone should feel:

- exploratory
- calm
- trustworthy
- slightly adventurous
- editorial rather than athletic-performance-focused

This is not Strava.
 This is not Garmin.
 This is Atlas Obscura for runners.

------

# **Core User Story**

A traveler opens the app in a new city before a morning run.

They:

1. If they have not opened the app before, they are presented with a request for location permissions.
2. choose a distance
3. choose a route mood
4. generate routes
5. select one
6. see what interesting things they will pass

The app should feel:

- fast
- minimal
- visually map-first
- emotionally specific

------

# **Primary User**

Business traveler staying in a hotel in an unfamiliar city.

They want:

- a trustworthy loop
- no manual route planning
- confidence before leaving
- some sense of discovery

------

# **Core Features**

## **1. Start Location**

User sees:

- current location on a map
- draggable start pin
- hotel/location label

------

## **2. Route Preferences**

User chooses:

### **Distance**

Simple slider:

- 3km to 15km

Display:

- distance
- estimated run time

Example:

```text
8 km • ~45 min
```

### **Route Mood**

Three large selectable cards:

#### **Efficient**

- direct
- minimal turns
- practical

#### **Green**

- parks
- paths
- quieter streets

#### **Waterfront**

- rivers
- coastlines
- promenades

------

## **3. Generate Routes**

User taps:

```text
Generate Routes
```

Loading state should feel:

- map-focused
- alive
- route traces animating onto map

Avoid generic spinners.

------

## **4. Route Results**

Show 3 candidate routes.

Each route card includes:

- route name
- distance
- estimated time
- small map thumbnail
- 1 sentence summary
- small tags:
  - Green
  - Waterfront
  - Quiet
  - Scenic

Example summary:

Quiet waterfront loop through residential streets with sunrise views along the river path.

Cards should feel:

- editorial
- premium
- readable at a glance

------

## **5. Route Detail**

Expanded route view.

Show:

- large map
- highlighted route
- simple elevation preview
- estimated time
- “What you’ll pass”

The “What you’ll pass” section is the emotional center of the app.

Example entries:

- hidden courtyard café
- old observatory
- riverside sculpture
- abandoned rail station

Each item should appear as:

- compact editorial card

- photo thumbnail

- short intriguing description

  

------

## **5. Permissions Modal**

A basic permissions modal explaining that we need access to their location. 

# **Visual Direction**

## **Mood**

Blend:

- Atlas Obscura editorial style
- modern travel publication
- premium mapping app

Avoid:

- gamification
- fitness dashboard overload
- dense metrics
- neon athletic branding

------

# **Design Keywords**

- cartographic
- editorial
- warm
- understated
- exploratory
- trustworthy
- early morning city atmosphere

------

# **UI Style**

## **Maps**

Routes should stand out clearly.

## **Typography**

Readable editorial typography.
 High information clarity.

## **Layout**

Large cards.
 Comfortable spacing.
 Minimal chrome.

## **Colors**

Muted neutrals with one accent color.

Avoid:

- bright sports-app gradients
- excessive saturation

------

# **Deliverables**

Please generate wireframes/mockups for:

1. Home / Start Screen
2. Route Preferences Screen
3. Loading / Generating Routes Screen
4. Route Results Screen
5. Route Detail Screen
6. Permissions Request Modal

This should be WIREFRAME only. We should not use high fidelity screens.