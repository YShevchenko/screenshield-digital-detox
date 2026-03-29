# Digital Detox / Screen Time Manager

## Product Specification

## Document Status

- Version: 1.0
- Status: Draft
- Scope: Product vision, goals, target audience, feature overview, monetization model
- Product Type: Mobile consumer app
- Platform Intent: React Native with Expo
- Local Persistence: SQLite
- Commercial Model: Free basic tier and Premium at $0.99

## Purpose

This document defines the product-level specification for Digital Detox.

It states what the product is for.

It describes who it serves.

It explains which user problems it is meant to solve.

It outlines the major feature areas that shape the experience.

It describes how the free and premium tiers create user value.

This document is intentionally product-facing.

It does not define implementation contracts.

It does not define test cases.

It does not define non-functional targets.

It does not define schema-level data structures.

It does not define architecture decisions beyond product assumptions.

## Product Summary

Digital Detox is a mobile app that helps individuals and families reduce unhealthy screen habits and create more intentional phone use.

The app combines awareness features with intervention features.

It shows users how they spend time on their devices.

It helps them set limits and focus intentionally.

It supports calmer routines around work, study, rest, and sleep.

It provides shared experiences for families who want device habits to improve together.

The product is designed to be helpful without feeling punitive.

It should feel calm, supportive, and practical.

It should help users make better choices repeatedly.

It should not rely on shame.

It should not assume users want total disconnection.

It should support gradual improvement.

## Product Vision

Digital Detox exists to help people reclaim attention from compulsive phone behavior without requiring extreme or unrealistic lifestyle changes.

The product vision is a world in which digital wellbeing is not abstract, elite, or fragile.

It should be ordinary.

It should be affordable.

It should fit daily life.

It should help people make better choices in the moments that matter.

The long-term vision is not only to report screen time.

The long-term vision is to guide healthier rhythms of attention, presence, family connection, and rest.

The app should become a trusted companion for people who want technology to serve their priorities instead of constantly disrupting them.

The product should make habit change feel possible.

The product should give users evidence that small changes can compound.

The product should support both solo improvement and household-level coordination.

The product should treat digital wellbeing as a behavior system rather than a single metric.

## Product Mission

Enable users to understand how they use their phones, decide what they want to change, and follow through with simple tools that reduce distraction and build healthier habits.

## Product Promise

Digital Detox promises a practical path from awareness to action.

The app should help users notice patterns.

The app should help users set realistic boundaries.

The app should help users maintain those boundaries with minimal friction.

The app should help users recover quickly after lapses.

The app should help users feel more in control of their time and attention.

## Core Problem

Many people believe they spend too much time on their phones.

They often know which behaviors are causing the problem.

They still struggle to change those behaviors consistently.

This gap exists because awareness alone is weak.

Passive dashboards rarely change habits on their own.

At the same time, rigid blocking systems often create resentment, avoidance, or quick uninstall behavior.

Users need something between passive reporting and harsh restriction.

They need a product that combines:

- visibility into behavior
- practical interventions
- flexible limits
- motivation to continue
- support for recovery after setbacks
- shared tools for family routines when relevant

## User Problems

Digital Detox is built to address the following recurring user problems.

### Unintentional Time Loss

Users lose significant time to repeated short pickups and app checks.

Each interaction feels small.

The total cost becomes large by the end of the day.

### Weak Focus Boundaries

Users intend to work, study, read, or rest.

They still drift into distracting apps or respond reflexively to notifications.

### Late-Night Overuse

Users want to stop scrolling at night.

They have difficulty breaking the pattern once they are tired.

### Notification Overload

Users feel fragmented by frequent alerts.

Even non-urgent notifications create anticipation and checking behavior.

### Low Follow-Through

Users often try habit changes in bursts.

They stop when systems feel too strict, too complicated, or too discouraging.

### Household Misalignment

Parents and families may want shared routines like phone-free meals or calmer bedtimes.

They often lack a simple, respectful coordination tool.

## Product Opportunity

There is clear opportunity for a mobile app that sits between built-in operating system tools and heavy-handed blocking apps.

Default screen-time tools are usually informative but limited.

Many productivity apps optimize for output rather than digital wellbeing.

Many blockers optimize for restriction rather than sustainability.

Digital Detox should occupy a different space.

It should be:

- more actionable than passive reporting
- more humane than hard lockout tools
- more holistic than a single-purpose timer
- more affordable than most subscription productivity suites
- more family-aware than purely individual focus apps

The low Premium price of $0.99 supports broad accessibility and a high-conversion value proposition if the product is genuinely useful in its free tier.

## Product Positioning

Digital Detox is a digital wellbeing app for people and families who want healthier phone habits without turning their lives into a strict productivity program.

It is not just a report.

It is not just a blocker.

It is not just a habit tracker.

It is a connected behavior-change product.

The product combines:

- screen time awareness
- situational control tools
- routine support
- progress reinforcement
- lightweight family coordination

## Positioning Statement

For individuals and families who want a healthier relationship with their phones, Digital Detox is a calm, affordable screen time manager that combines tracking, focus tools, app limits, challenges, family coordination, notification batching, bedtime support, and widgets in one place.

Unlike passive screen-time reports, it helps users act on their intentions every day.

## Product Principles

The following principles define the intended character of the product.

### Calm By Design

The product should reduce stress, not add to it.

The visual and verbal tone should be steady and supportive.

The app should not compete for attention with manipulative engagement tactics.

### Actionable Over Passive

Important insights should lead naturally to useful actions.

If the product identifies a pattern, it should suggest a relevant next step.

### Flexible Over Punitive

Users should be able to choose stricter or gentler modes.

The product should support sustainable change rather than forcing absolute perfection.

### Progress Over Shame

The app should acknowledge setbacks without framing them as failure.

Users should feel encouraged to adjust and continue.

### Useful On Day One

The first session should produce value quickly.

The user should not need weeks of history before the app becomes meaningful.

### Privacy-Conscious By Default

The product should avoid unnecessary data collection.

Users should understand what is stored locally and what is shared when family features are enabled.

### Coordination Without Surveillance

Family features should help people align around routines.

They should not normalize invasive monitoring.

### Affordable Premium

Premium should feel easy to justify.

The product should earn trust through a genuinely useful free tier.

## Product Goals

The goals below define the intended product outcomes.

### Goal 1: Reduce Unintentional Screen Time

Help users lower time spent in self-identified distracting patterns.

This includes repeated pickups, endless short sessions, and excessive time in selected apps or categories.

### Goal 2: Improve Focus Quality

Help users create periods of protected attention for work, study, reading, conversations, and rest.

### Goal 3: Improve Evening Device Habits

Help users disconnect more consistently before sleep and reduce late-night overstimulation.

### Goal 4: Reduce Interruption Load

Help users experience fewer unnecessary notification-driven context switches.

### Goal 5: Support Sustainable Habit Change

Help users build repeatable routines rather than temporary bursts of motivation.

### Goal 6: Support Shared Household Routines

Help families and households establish device habits together without making the product feel authoritarian.

### Goal 7: Deliver Clear Everyday Value In The Free Tier

Ensure users can benefit from the app without paying.

The free tier must be practically useful.

### Goal 8: Provide Obvious Upgrade Value At $0.99

Make Premium feel like a meaningful expansion of control, insight, and coordination at a very low monthly price.

## Product Success Themes

Success for this product should look like several user-level outcomes happening together.

Users should understand their device behavior better.

Users should act on that understanding.

Users should maintain at least one protective routine over time.

Users should feel less reactive during key parts of the day.

Users should perceive the app as supportive rather than judgmental.

Users should see enough ongoing value to either stay active in free or convert willingly to Premium.

## Non-Goals

The following are explicitly outside the product intent for this specification.

- full enterprise device management
- an advertising-supported engagement platform
- punitive surveillance software
- a medical or therapeutic treatment product
- a social media network
- a child-only parental control suite
- a replacement for every operating system feature
- a hardcore productivity culture app aimed solely at maximizing output

## Target Audience Overview

Digital Detox targets consumers who already feel some friction with their phone habits and want practical support changing them.

The audience includes both individual users and multi-person households.

The product is especially relevant when users:

- feel distracted or overstimulated
- want more control over time spent in specific apps
- want stronger routines around work, study, or sleep
- want low-drama family coordination around device use
- value affordability

The product is not primarily for users who want absolute lockout above all else.

It is also not primarily for users who are only curious about metrics and have no interest in changing behavior.

## Primary Target Segments

### Segment A: Busy Professionals

These users want fewer interruptions during work hours and a clearer boundary between work, rest, and personal time.

They often feel fragmented by notifications and habitual checking.

They value fast setup.

They prefer practical tools over self-help language.

They are likely to use:

- focus modes
- app limits for social or news apps
- notification batching
- widgets
- bedtime mode

Their main success metric is fewer reactive phone interactions during work and evenings.

### Segment B: Students

These users struggle with concentration during study and class-related work.

They often lose time to entertainment apps, messaging, and short browsing loops.

They respond well to visible progress and challenge structures when those systems do not feel childish.

They are likely to use:

- scheduled focus modes
- app limits during study windows
- phone-free challenges
- widgets showing progress
- bedtime mode during exam periods

Their main success metric is longer stretches of uninterrupted study and better consistency.

### Segment C: Parents And Families

These users want calmer household routines and fewer arguments about device use.

They care about coordination more than surveillance.

They want tools that support shared agreements like device-free meals, homework focus periods, and bedtime routines.

They are likely to use:

- family coordination
- shared challenges
- household quiet hours
- bedtime mode
- family widgets or family status views

Their main success metric is more consistent shared routines with less negotiation fatigue.

### Segment D: Wellness-Oriented Adults

These users care about mindfulness, balance, and sleep hygiene.

They may not describe themselves as productivity-focused.

They want calmer, more intentional technology use.

They are likely to use:

- bedtime mode
- phone-free challenges
- gentle app limits
- reflective summaries
- widgets showing screen-time awareness

Their main success metric is feeling less overstimulated and more present.

### Segment E: Users Recovering From Burnout Or Overload

These users feel mentally tired and want immediate relief from interruptions and compulsion loops.

They need low-friction onboarding.

They are likely to abandon any system that feels too demanding.

They are likely to use:

- quick-start focus modes
- notification batching
- lightweight app limits
- short phone-free routines
- simple dashboards

Their main success metric is a fast reduction in stress and reactivity.

## Secondary Target Segments

### Segment F: Casual Self-Improvers

These users are not deeply committed to habit systems.

They still want to spend less time on their phones.

They need immediate clarity and low effort.

### Segment G: Couples And Roommates

These users may not need a full family model.

They still benefit from shared challenges and agreed device-free windows.

### Segment H: Parents Modeling Better Behavior

These users may be motivated less by their own screen time and more by the example they set for children.

They want to change household norms.

## User Mindsets

The product should feel relevant to several recurring mindsets.

- I know my phone use is higher than I want, but I do not know what to change first.
- I can focus for a while, then I slip back into checking apps without thinking.
- I want help, but I do not want a system that feels harsh or controlling.
- I need calmer evenings and better sleep.
- I want my family to agree on routines instead of arguing about them.
- I am willing to pay a small amount if the app actually improves my day.

## Core User Jobs

### Functional Jobs

- Show me how much time I spend on my phone.
- Show me which apps or behaviors are driving that time.
- Help me protect work, study, or rest periods.
- Help me set realistic limits for distracting apps.
- Help me reduce the pull of notifications.
- Help me stop scrolling before bed.
- Give me motivating structures that make healthy habits easier to maintain.
- Help my household follow shared device rules and routines.

### Emotional Jobs

- Help me feel more in control.
- Help me feel less guilty and more intentional.
- Help me feel supported rather than judged.
- Help me feel that change is realistic.

### Social Jobs

- Help me be more present with people around me.
- Help me create shared expectations with family or roommates.
- Help me model healthier device habits.

## Product Experience Model

The product experience should follow a simple recurring loop.

### 1. Observe

The user sees their screen-time patterns, app trends, or interruption signals.

### 2. Decide

The app helps the user choose a goal, routine, challenge, or protective rule.

### 3. Act

The user starts a focus mode, enables bedtime mode, sets an app limit, or joins a challenge.

### 4. Reflect

The app shows progress, adherence, and helpful patterns.

### 5. Adjust

The user modifies goals and limits based on lived experience.

This loop should feel natural throughout the product.

## Product Scope

This specification covers the following product domains:

- screen time tracking
- focus modes
- app limits
- phone-free challenges
- family coordination
- notification batching
- bedtime mode
- widgets
- free and premium monetization

These domains should work as one connected product.

The experience should not feel like a set of unrelated utilities.

## Feature Overview

### 1. Screen Time Tracking

Screen time tracking is the foundation of the app.

Users need to understand their behavior before they can meaningfully improve it.

The tracking experience should surface:

- total daily screen time
- weekly comparisons
- time trends over recent periods
- app-level and category-level breakdowns where supported
- pickup frequency or session counts where supported
- time-of-day usage patterns
- signals about which routines are improving or worsening

Tracking should answer practical questions.

How much time did I spend on my phone today.

Which apps took the most time.

When do I tend to lose control.

Am I improving compared with last week.

Tracking should feel alive rather than static.

It should connect to action.

Examples include:

- high late-night usage leading to a bedtime recommendation
- frequent short pickups suggesting notification batching
- heavy use of a distracting app leading to an app-limit suggestion
- scattered daytime behavior leading to a focus-mode suggestion

The screen-time experience should support both quick glances and deeper review.

### 2. Focus Modes

Focus modes help users create protected time blocks for intentional activity.

They are central to the app's practical value.

Focus modes should support:

- named modes such as Work, Study, Family Time, Reading, Deep Focus, and custom options
- manual start and stop
- scheduled activation
- configurable durations
- connections to app-limit behavior
- optional notification behavior changes
- visible session progress
- end-of-session feedback

Focus modes should feel fast to enter.

A user should be able to start a session in seconds.

More advanced customization should exist for engaged users without burdening first-time users.

The purpose of focus mode is not punishment.

The purpose is to reduce friction between intention and follow-through.

### 3. App Limits

App limits help users create boundaries around apps or categories that repeatedly undermine their goals.

These limits should be understandable and realistic.

They should support several common patterns:

- daily time caps
- category caps
- time-window rules
- stricter behavior during focus periods
- warnings before a threshold is reached
- post-limit actions such as pause, wait, override, or stop depending on capability and tier

The product should help users set reasonable first limits.

If a user spends three hours a day in a social app, the app should recommend a gradual reduction rather than an extreme change that is likely to fail.

App limits should be framed as self-protection rather than self-punishment.

### 4. Phone-Free Challenges

Phone-free challenges add motivation and structure.

They convert vague intentions into bounded commitments.

Challenge types may include:

- no-phone meal windows
- morning reset routines
- evening wind-down routines
- study sprint series
- weekend focus blocks
- family participation challenges
- user-created custom challenges

Challenges should include:

- a clear goal
- a defined duration or schedule
- a visible success condition
- progress feedback
- completion feedback
- optional streak support
- historical outcomes

Challenges should feel encouraging and credible.

They should not feel childish.

They should not use manipulative gamification.

### 5. Family Coordination

Family coordination expands the app from an individual habit tool into a shared routine tool.

The focus should be alignment, not surveillance.

This area should support:

- family group setup
- shared routines
- shared challenges
- quiet-hour coordination
- visible participation states where appropriate
- role distinctions such as organizer and member
- consent-aware visibility

The product should help answer practical household questions:

Are we doing phone-free dinner tonight.

Is a family quiet period active.

Did we complete this week's challenge.

Is bedtime mode active for the shared evening routine.

Family features should support healthier conversations.

They should not turn the app into a constant monitoring system.

### 6. Notification Batching

Notification batching helps reduce interruption frequency by collecting non-urgent notifications into delivery windows.

This feature addresses one of the strongest triggers of compulsive checking.

Notification batching should support:

- user-defined delivery windows
- exceptions for priority contacts or categories
- different behavior during focus modes
- summary delivery moments
- visible reassurance about exception handling
- feedback showing reduced interruption load where possible

Trust is essential.

Users must feel confident that genuinely important communication can still reach them.

The feature should therefore be clear, predictable, and easy to adjust.

### 7. Bedtime Mode

Bedtime mode supports healthier evening routines by helping users reduce stimulating phone activity before sleep.

This feature should be simple to understand and easy to adopt.

Bedtime mode should support:

- scheduled nightly activation
- calmer device-use expectations
- reduced access to selected distracting apps
- quieter notifications or batched notifications
- reminders to begin winding down
- optional exceptions
- streaks or adherence summaries

Bedtime mode should work for both gentle and strict users.

Some users will want reminders and nudges.

Some users will want more forceful boundaries.

The feature should support both without becoming confusing.

### 8. Widgets

Widgets make the product visible without requiring users to open the app.

They strengthen habit continuity.

Useful widget surfaces may include:

- today's total screen time
- current focus mode state
- app-limit progress
- challenge progress
- bedtime countdown
- family routine status

Widgets should be glanceable.

They should emphasize a single useful signal or action.

They should not feel like compressed dashboards.

## Cross-Feature Product Logic

The product should feel coherent because its features reinforce each other.

Important relationships include:

- screen-time data informing recommendations
- focus modes tightening app-limit behavior
- bedtime mode changing notification behavior
- challenges using focus modes or bedtime routines as building blocks
- family coordination hosting shared challenges
- widgets showing whichever intervention matters most right now

The user should experience one system of support.

The app should not feel modular in a fragmented way.

## Core User Flow

### First Session

The first session should move from intention to action quickly.

A recommended flow is:

- welcome and product framing
- choose a primary goal
- request relevant permissions
- show a baseline or expected value preview
- set up one meaningful intervention
- land on a home view that shows current status and next steps

The first session should end with the user feeling that the app is already helping.

### Daily Returning Use

A returning user should be able to:

- check daily status quickly
- start a focus mode fast
- review remaining limit headroom
- see whether a challenge is active
- confirm bedtime timing
- understand if a household routine is active

The home experience should support very short visits.

### Weekly Reflection

The app should also support a longer reflective rhythm.

Users should be able to review:

- total weekly change
- strongest distraction sources
- best focus periods
- bedtime consistency
- challenge outcomes
- recommendations for small adjustments

## Recommended Product Tone

The product voice should be:

- calm
- clear
- practical
- supportive
- adult
- respectful

The product voice should avoid being:

- shaming
- alarmist
- manipulative
- preachy
- childish
- overly clinical

Examples of good tone:

- You spent more time on social apps than usual tonight. Want to start bedtime mode earlier tomorrow.
- You completed three focus sessions this week.
- Your dinner challenge streak is active again.

Examples of bad tone:

- You failed again.
- Your screen time is terrible.
- You are addicted.

## Value Accessibility

The product should support different levels of engagement.

Low-engagement users should still get value from:

- screen-time summaries
- quick focus starts
- basic app limits
- widgets
- bedtime reminders

High-engagement users should get additional value from:

- multiple customized modes
- layered rules
- richer analytics
- advanced challenge use
- family coordination

The product should not force everyone into the same usage style.

## Trust Model

Digital wellbeing software depends heavily on trust.

Users must believe:

- the app is honest about what it can and cannot do
- the data is meaningfully useful
- important notifications will not disappear unexpectedly
- family features will not become invasive
- the free tier is real value
- Premium is an upgrade, not a trap

Trust should be reinforced through predictable behavior and transparent copy.

## Monetization Model

### Commercial Approach

Digital Detox uses a freemium model.

The basic tier is free.

Premium is priced at $0.99.

The low price is a strategic part of the product.

It positions the upgrade as lightweight, accessible, and easy to justify.

The business model should align with the product mission.

The app should not monetize by advertising.

The app should not sell user attention.

The app should not sell personal behavior data.

### Monetization Principles

- Free must be useful enough to build trust.
- Premium must unlock meaningful additional value.
- Upgrade prompts must appear in context.
- The user should not feel punished for staying free.
- The user should understand exactly why Premium helps.
- The low price should increase conversion, not excuse weak value.

### Free Tier Positioning

The free tier should provide a complete basic experience for a single user.

A free user should be able to understand their screen habits and take meaningful first steps to improve them.

Free should support the product promise in a lightweight form.

Free-tier value should likely include:

- core screen-time summaries
- basic trend visibility
- a limited number of focus modes
- basic app limits
- standard bedtime mode
- a starter set of phone-free challenges
- a small set of widgets

The exact boundary can evolve later.

The principle cannot.

Free must not feel like a locked demo.

### Premium Positioning

Premium is for users who want stronger structure, deeper insight, and broader coordination.

At $0.99, Premium should feel like a small monthly purchase with clear daily benefit.

Premium should be framed as unlocking a fuller system for intentional phone use.

Premium should expand depth rather than replace the basics.

Likely Premium value areas include:

- deeper analytics and longer trend history
- more focus modes and more scheduling flexibility
- more advanced app-limit rules
- richer challenge creation and tracking
- family coordination features
- more detailed notification batching controls
- more bedtime-mode options
- expanded widget selection

### Example Free Versus Premium Split

This split is illustrative and may be refined later.

Free may include:

- daily screen-time total
- simple weekly comparison
- one or two custom focus modes
- one set of basic app limits
- default bedtime schedule support
- starter individual challenges
- a limited widget set

Premium may include:

- advanced analytics
- unlimited or expanded focus mode configurations
- scheduled and contextual app limits
- challenge builder and longer history
- family groups and shared routines
- advanced batching exceptions and schedules
- enhanced bedtime customization
- full widget library

The split should clearly differentiate value while preserving free usefulness.

### Upgrade Triggers

Upgrade prompts should appear when the user reaches meaningful edges of value.

Examples include:

- attempting to create another custom focus mode
- trying to set an advanced app-limit schedule
- trying to join or create a family group
- requesting a richer trend view
- wanting more widgets
- trying to create custom challenge templates

The prompt should explain the concrete benefit.

The prompt should not interrupt important user flows unnecessarily.

### Premium Narrative

The Premium message should be simple:

Free helps you understand and start improving.

Premium helps you personalize, deepen, and sustain that improvement.

At $0.99, the ask should feel proportional to the value.

### Plan Philosophy

The current specification defines one paid tier.

The product should avoid pricing complexity in its initial positioning.

There should be no ads.

There should be no hidden pay-per-feature transactions.

There should be no confusing pack system.

## Product Differentiation

Digital Detox should stand out through the combination of:

- a calm tone
- practical actionability
- affordable Premium pricing
- support for both personal and family routines
- balanced control rather than extreme restriction
- attention to evening use and notification overload

The combination matters more than any single feature.

The product should feel broader than a focus timer and more humane than a hard blocker.

## Example User Scenarios

### Scenario 1: Distracted Professional

A professional notices dozens of phone pickups during the workday.

They install the app.

They review basic screen-time data.

They create a Work focus mode.

They batch non-urgent notifications.

They add a time limit for a distracting social app.

Within a week they experience longer protected work blocks and fewer reactive checks.

### Scenario 2: Student Preparing For Exams

A student wants fewer distraction spirals during study.

They create a Study focus mode.

They start a seven-day challenge.

They configure limits for entertainment apps during study hours.

They use a widget to track daily progress.

The app helps convert broad intention into a repeatable routine.

### Scenario 3: Family Seeking Device-Free Evenings

A household wants calmer dinners and better bedtime consistency.

They create a family group.

They join a device-free dinner challenge.

They enable a shared evening quiet period.

They use bedtime mode as part of the nightly routine.

The product gives the household a shared structure without turning into surveillance software.

### Scenario 4: Adult Improving Sleep Hygiene

A user notices that overuse happens mostly after 10:30 PM.

They enable bedtime mode.

They quiet or batch evening notifications.

They track adherence over several weeks.

The app helps them reduce late-night scrolling with minimal daily effort.

## Adoption Strategy

The product should encourage gradual adoption.

Users should not feel pressure to configure every feature.

A healthy adoption path may be:

- start with awareness
- enable one focus mode
- add one app limit
- test bedtime mode
- try a challenge
- later adopt family coordination if relevant

This progression reduces overwhelm and supports retention.

## Habit Strategy

The product should reinforce sustainable behavior change through:

- awareness
- realistic suggestions
- small wins
- visible progress
- recovery after lapses
- periodic reflection

The app should not encourage obsessive self-tracking.

It should help users build better habits while staying psychologically lightweight.

## Product Boundaries

The product should remain honest about platform realities.

Some screen-time measurement and intervention behavior may depend on platform permissions and operating system support.

The user-facing promise should always remain credible.

Where support is limited, the app should still provide value through whatever parts of the experience remain available.

The product promise must not depend on exaggerated claims.

## What Good Looks Like

The product is succeeding when users can say:

- I understand my screen habits better.
- I spend less time checking my phone automatically.
- I can protect important focus periods more reliably.
- My evenings are calmer.
- My family has clearer routines around devices.
- The app helps without making me feel judged.
- Paying $0.99 for Premium feels reasonable if I want more depth.

## Final Product Definition

Digital Detox is a mobile digital wellbeing app for individuals and families who want healthier phone habits through awareness, flexible control, practical routines, and lightweight accountability.

It combines screen time tracking, focus modes, app limits, phone-free challenges, family coordination, notification batching, bedtime mode, and widgets in one connected experience.

The free tier delivers meaningful everyday value.

Premium at $0.99 unlocks deeper control, richer personalization, and broader coordination.

The defining promise of the product is simple.

Less reactive phone use.

More intentional time.

Healthier daily routines.
