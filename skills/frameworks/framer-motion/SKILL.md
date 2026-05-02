\# Framer Motion Skill



\## When to Apply

Automatically use Framer Motion when the task involves:

\- Page transitions, route changes

\- Animating components in/out (mount/unmount)

\- Hover, tap, drag interactions

\- Scroll-based animations

\- Loading skeletons or spinners

\- Modal, drawer, toast animations

\- List item stagger animations

\- Any CSS animation that could be done better with motion



\## Installation

```bash

npm install framer-motion

```



\## Core Patterns



\### Basic Animation

```jsx

import { motion } from "framer-motion";

<motion.div animate={{ opacity: 1 }} initial={{ opacity: 0 }} />

```



\### Page Transition

```jsx

<motion.div

&#x20; initial={{ opacity: 0, y: 20 }}

&#x20; animate={{ opacity: 1, y: 0 }}

&#x20; exit={{ opacity: 0, y: -20 }}

&#x20; transition={{ duration: 0.3 }}

/>

```



\### Stagger Children

```jsx

const container = {

&#x20; hidden: { opacity: 0 },

&#x20; show: { opacity: 1, transition: { staggerChildren: 0.1 } }

};

const item = { hidden: { opacity: 0, y: 20 }, show: { opacity: 1, y: 0 } };



<motion.ul variants={container} initial="hidden" animate="show">

&#x20; {items.map(i => <motion.li key={i} variants={item} />)}

</motion.ul>

```



\### Hover \& Tap

```jsx

<motion.button whileHover={{ scale: 1.05 }} whileTap={{ scale: 0.95 }}>

&#x20; Click me

</motion.button>

```



\### AnimatePresence (for exit animations)

```jsx

import { AnimatePresence, motion } from "framer-motion";

<AnimatePresence>

&#x20; {isVisible \&\& <motion.div exit={{ opacity: 0 }} />}

</AnimatePresence>

```



\## Rules

\- Always prefer `motion.div` over plain `div` for animated elements

\- Use `AnimatePresence` whenever components conditionally render

\- Use `variants` for complex or reusable animations

\- Keep `transition.duration` between 0.2–0.5 for UI feel

\- Never use raw CSS keyframes when Framer Motion can handle it

