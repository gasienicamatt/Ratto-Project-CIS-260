# Software Requirements Specification
## For <Ratto>

Version 0.1  
Prepared by <Judy>  
<CIS 260>  
<12.5.2026>  

Table of Contents
=================
* [Revision History](#revision-history)
* 1 [Introduction](#1-introduction)
  * 1.1 [Document Purpose](#11-document-purpose)
  * 1.2 [Product Scope](#12-product-scope)
  * 1.3 [Definitions, Acronyms and Abbreviations](#13-definitions-acronyms-and-abbreviations)
  * 1.4 [Document Overview](#14-document-overview)
* 2 [Product Overview](#2-product-overview)
  * 2.1 [Product Perspective](#21-product-perspective)
  * 2.2 [Product Functions](#22-product-functions)
  * 2.3 [Product Constraints](#23-product-constraints)
  * 2.4 [User Characteristics](#24-user-characteristics)
  * 2.5 [Assumptions and Dependencies](#25-assumptions-and-dependencies)
  * 2.6 [Apportioning of Requirements](#26-apportioning-of-requirements)
* 3 [Requirements](#3-requirements)
  * 3.1 [External Interfaces](#31-external-interfaces)
    * 3.1.1 [User Interfaces](#311-user-interfaces)
    * 3.1.2 [Hardware Interfaces](#312-hardware-interfaces)
    * 3.1.3 [Software Interfaces](#313-software-interfaces)
  * 3.2 [Performance](#32-performance)
  * 3.3 [Reliability](#33-reliability)
  * 3.4 [Design and Implementation](#34-design-and-implementation)
    * 3.4.1 [Installation](#341-installation)
    * 3.4.2 [Distribution](#342-distribution)
    * 3.4.3 [Maintainability](#343-maintainability)
    * 3.4.4 [Reusability](#344-reusability)
    * 3.4.5 [Portability](#345-portability)
    * 3.4.6 [Cost](#346-cost)
    * 3.4.7 [Deadline](#347-deadline)
    * 3.4.8 [Proof of Concept](#348-proof-of-concept)
* 4 [Verification](#4-verification)

## Revision History
| Name | Date    | Reason For Changes  | Version   |
| Judy |12.03.26 | Initial version     |    v1.0   |
| Judy |12.04.26 | Updates             |    v1.01  |
| Judy |12.05.26 | Final updates       |    v1.02  |

## 1. Introduction
> This document specifies the functional and technical contents of the application titled Ratto. It serves as a formal continuation of the Business Proposal submitted on August 29th, 2026.

### 1.1 Document Purpose
The purpose of this document is to break down the technical aspects of the Ratto application, define its architecture, and explain the underlying principles explored during its creation during the course of the fall semester. It's intended for evaluation by the teacher.

### 1.2 Product Scope
This document covers Ratto, a 2D action RPG developed in GameMaker 2.3 for Microsoft Windows computers.
* Core functionality - Players control a mouse with a very floppy sword, upgrades it, defeats enemies and allocates points in one of 5 skills.
* Project goals - To create a fun, engaging experience and to create something memorable.
* Future expansion - This version will be expanded into a full game and published on Steam and itch.io. Many more bosses, enemies, levels and features are planned

### 1.3 Definitions, Acronyms and Abbreviations
* RPG - Roll Playing Game
* Physics-based - it uses Gamemaker's 2D box engine calculations for movement and interaction with other physics objects.
* GM2 -GameMaker 2.3, the engine that's used to run this application
* 2DBox - the internal framework that runs GM physics calculations 

### 1.4 Document Overview
The rest of this document details the poduct overview as well as software and hardware requirements that this software must adhere to and the publishing on storefronts.

## 2. Product Overview
> Ratto is a standalone, single-player 2D action RPG with incremental features built using the GM engine for Microsoft Windows.

### 2.1 Product Perspective
This is a spiritual successor to Ginormo Sword, a flash game released in 2008 by Baraboga games and available online. It features many similarities, such as a gigantic sword, map structure and level-based game design, but differenciates itself by its art style, and physics-based gameplay

### 2.2 Product Functions
* Must allow the player to swing their sword without any visual hickups
* Will feature at least 5 levels and a final boss area
* Will have at least one store populated with rabbits saved during the course of the game
* Must feature animations for each character including the player
* Must have a desired amount of feedback when the player performs actions, such as buying items or swinging a sword. This feedback may include music and sound effects
* Will have to feature a small soundtrack and sound effects for many actions  

### 2.3 Product Constraints
* Cannot run on anything other than Windows PCs at this time
* Has to pass a Valve review for Steam publishing
* Any amount of customer service will be limited to the Steam and itch.io forums

### 2.4 User Characteristics
* Fans of older RPG games - Fans of older games like Zelda and Ginormo Sword as well as pixel art fans .
* Incremental genre fans - Players familiar with Cookie Clicker-esque games. Many fans of Ginormo Sword also fall into this category.
* Indie game fans - Players who buy and explore new indie games. Some YouTubers as well.

### 2.5 Assumptions and Dependencies
Updates to GM can slow down the progress, for this reason the engine will not be upded further than the 2026  October LTE revision. Future updates to Windows systems may break this software as well unless proper compatibility is considered.

### 2.6 Apportioning of Requirements
To meet the December 2026 CIS 260 capstone deadline, features are divided between the current prototype and planned final release in 2027:
* Current prototype: Includes the overworld map, one playable combat level, a shop with sword upgrade, sword physic, basic enemy AI
* After college expansion: Adds the remaining levels and bosses, rare enemy variants, skills and spells, weapon sheathing/shield mechanics, automated attack options, and music and soud effects.
* Commercial launch v1.0: Completes full testing, bug fixing, Steam SDK and itch.io integration, for a $1 release on both sites.

## 3. Requirements
> This software was designed to run on Windows computers. It is provided as a zipped file and requires unpacking before use.

> The recommended requiremens:
* OS: At least Windows 10 (64-bit)
* Processor: Dual-core CPU (2.0 GHz or faster)
* Memory: 2 GB RAM
* Graphics: DirectX 11-compatible GPU with at least 512 MB VRAM (Intel HD Graphics 4000 or equivalent)
* DirectX: Version 11
* Storage: 20 MB available space

### 3.1 External Interfaces
> This subsection defines all the inputs into and outputs requirements of the software system. Each interface defined may include the following content:
* Keyboard and mouse or a controller with Xinput is required to play, the input will be used for actions in-game
* A monitor for displaying the graphics and the state of the application
* Headphones or speaker for audio output

#### 3.1.1 User interfaces
The game will feature main menus, with settings and buttons for navigation. Sliders for assigning the volume amount and tick boxes for turning that on and off. The sjop will be used by walking around and pressing the "E" button to purchase items. If the specified amount of cheese is not in the player's possession they will be told they don't have enough.

#### 3.1.2 Hardware interfaces
Mouse key presses and held buttons will be detected for interactions. Key presses and holds will similarily be used for menus, gameplay and for using window buttons. 

#### 3.1.3 Software interfaces
This game will be able to interface with the Steam client via the Steam SKD. To do this the user will need a stable internet connection, a Steam account, and a purchased copy of the game. Similarily, the itch.io launcher will be integrated into its own version of the game, for this the user will also need the launcher and the account with internet access.

### 3.2 Performance
Any laptop with a refresh rate lower than 60 can cause the internal simulation to break causing physics bugs and visual glitches.

### 3.3 Reliability
The game has to feature as few edge cases and hard bugs as possible on delivery. 

### 3.5 Design and Implementation
This game will not need any advance knowledge to be installed, the bulk of the installation will be done via Steam SDK

#### 3.5.1 Installation
The current version needs to be unzipped to be playable. A future version could feature installation depending on how the size will be affected and how Steam SKD functions to install the files.

#### 3.5.2 Distribution
The game will be distributed via Steam and itch.io which are allowed in most countries. For the ones that don't allow these platforms a separate purchase option could be made available later via a dedicated Ratto game with a paypal option. 

#### 3.5.3 Maintainability
A current version of Gm as well as the GM account will be necessary to update this game in the future.

#### 3.5.4 Reusability
Some aspects of this game can be reused later. The text generation is running via Scribble which is a 3rd party framework and can be reused freely through their open source license, any changes made can be later used in future products.

#### 3.5.5 Portability
Due to it being made in Gamemaker 2.3 the software will be easity portable to Mac and Linux, and consoles. Although for MAc and consoles it would have to be submitted through a lengthy and costly certification process. 

#### 3.5.6 Cost
This game will cost $1 on each platform. With the cut on Steam this gives about 70 cents per copy sold

#### 3.5.7 Deadline
The current plan is to deliver a fully playable, feature complete, and polished Ratto experience before the end of 2027

#### 3.5.8 Proof of Concept
The game is attached to the repository as a playable .exe version. The current proof of concept features a map, one level, and a store with upgrade functionality.

## 4. Verification
>The software will be tested via a mix of informal qa and larger more spread out testing, planned to be administered monthly.
* Informal testing - There are 3 people I know who cna test this with me and provide me with feedback and criticism although they are biased due to our long relationshiip.
* Monthly testing - A random assortment of users would be gathered and allowed to play a version of the game. Then they would have to fill out a survey with their experience rating which features they liked the most, which they liked the least and what changes they would like to see.
* Beta - Steam allows their developers to produce beta keys which can be used to give access to testers without a fear of the files being redistibuted. The access can be revoked as well if any fould play is discovered. The participants would get a full version of the game when it is out as a thank you for testing as well as their name/nickname in the credits.

<!-- Based on a template from : https://github.com/QORKRU/Template-SRS/blob/master/template.md#12-product-scope-->
<!-- ieee 15288:2015 -->

