-- seed_21_technical_branches.sql
-- Fills in the last empty topics on the platform: the 12 topics across
-- Technical > ECE, Mechanical, Civil, and EEE (3 topics each) that were
-- deliberately deferred during the earlier "every topic gets 25
-- questions" pass. These get 10 hand-verified questions each, closing
-- every remaining "No questions available" gap in the app.
-- Additive only; safe to run once after seed_20_cs_batch1.sql.

-- ============================================================
-- Technical > ECE > Digital Electronics
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What does a NAND gate represent?', 'An OR gate inverted', 'An AND gate inverted', 'An XOR gate inverted', 'A NOT gate only', 'b', 'NAND is a NOT-AND gate: an AND gate followed by an inverter.', 'easy'),
  ('How many input combinations does a 3-input logic gate have?', '4', '6', '8', '9', 'c', '2^3 = 8 combinations.', 'easy'),
  ('What is the output of an XOR gate when both inputs are the same?', '0', '1', 'Depends on the gate', 'Undefined', 'a', 'XOR outputs 0 when both inputs match.', 'medium'),
  ('Convert binary 1010 to decimal.', '8', '9', '10', '12', 'c', '1010 in binary = 8+0+2+0 = 10.', 'easy'),
  ('What is a flip-flop used for?', 'To store one bit of data', 'To amplify signals', 'To convert AC to DC', 'To generate clock pulses', 'a', 'A flip-flop is a basic memory element that stores one bit.', 'medium'),
  ('How many flip-flops are needed to build a 4-bit register?', '2', '3', '4', '8', 'c', 'Each flip-flop stores one bit, so 4 are needed for 4 bits.', 'easy'),
  ('What does a multiplexer do?', 'Selects one of several inputs and forwards it to a single output', 'Splits one input into many outputs', 'Stores data permanently', 'Converts digital to analog', 'a', 'A multiplexer routes one of many input signals to a single output line.', 'medium'),
  ('In Boolean algebra, what is A + A''  (A OR NOT A)?', '0', '1', 'A', 'A''', 'b', 'A OR its complement is always true (1).', 'medium'),
  ('What is the decimal equivalent of hexadecimal 1F?', '29', '30', '31', '32', 'c', '1F in hex = 1x16 + 15 = 31.', 'medium'),
  ('Which gate is known as a universal gate?', 'AND', 'NAND', 'XOR', 'OR', 'b', 'NAND (and NOR) gates can be used to implement any other logic gate.', 'medium')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'digital-electronics';

-- ============================================================
-- Technical > ECE > Analog Electronics
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What is the function of a diode?', 'To allow current flow in only one direction', 'To amplify voltage', 'To store charge', 'To generate oscillations', 'a', 'A diode conducts current in only one direction.', 'easy'),
  ('What does a transistor primarily function as?', 'An amplifier or switch', 'A power source', 'A capacitor', 'A resistor only', 'a', 'Transistors are fundamentally used as amplifiers or electronic switches.', 'easy'),
  ('What is the unit of capacitance?', 'Ohm', 'Farad', 'Henry', 'Tesla', 'b', 'Capacitance is measured in Farads.', 'easy'),
  ('What is the typical forward voltage drop of a silicon diode?', '0.3 V', '0.5 V', '0.7 V', '1.2 V', 'c', 'A silicon diode typically has a forward voltage drop of about 0.7 V.', 'medium'),
  ('What does an operational amplifier (op-amp) ideally have as input impedance?', 'Zero', 'Very low', 'Infinite (very high)', 'Negative', 'c', 'An ideal op-amp has infinite input impedance, drawing no input current.', 'medium'),
  ('What is the purpose of a rectifier circuit?', 'To convert AC to DC', 'To convert DC to AC', 'To amplify signals', 'To filter noise', 'a', 'A rectifier converts alternating current to direct current.', 'easy'),
  ('In a common-emitter transistor amplifier, what is the phase relationship between input and output?', 'In phase', '90 degrees', '180 degrees out of phase', '270 degrees', 'c', 'A common-emitter amplifier inverts the signal, producing a 180-degree phase shift.', 'medium'),
  ('What does a capacitor block in a circuit?', 'AC', 'DC', 'Both AC and DC', 'Neither', 'b', 'A capacitor blocks DC while allowing AC to pass (at steady state).', 'medium'),
  ('What is the gain of an ideal op-amp in open-loop configuration?', 'Zero', 'One', 'Very high (theoretically infinite)', 'Negative', 'c', 'An ideal op-amp has theoretically infinite open-loop gain.', 'medium'),
  ('Which semiconductor material is most commonly used in modern electronic devices?', 'Silicon', 'Copper', 'Aluminum', 'Iron', 'a', 'Silicon is the dominant semiconductor material in electronics manufacturing.', 'easy')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'analog-electronics';

-- ============================================================
-- Technical > ECE > Communication Systems
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What does AM stand for in radio communication?', 'Automatic Modulation', 'Amplitude Modulation', 'Amplified Message', 'Analog Method', 'b', 'AM stands for Amplitude Modulation.', 'easy'),
  ('What does FM stand for?', 'Frequency Modulation', 'Fixed Modulation', 'Fast Message', 'Frequency Multiplexing', 'a', 'FM stands for Frequency Modulation.', 'easy'),
  ('What is the primary advantage of FM over AM?', 'Lower bandwidth', 'Better noise immunity', 'Simpler circuitry', 'Longer range always', 'b', 'FM is more resistant to amplitude-based noise than AM.', 'medium'),
  ('What is the Nyquist sampling rate for a signal with maximum frequency 4 kHz?', '4 kHz', '6 kHz', '8 kHz', '16 kHz', 'c', 'The Nyquist rate is twice the maximum frequency: 2 x 4 = 8 kHz.', 'medium'),
  ('What does the term "bandwidth" refer to in communication systems?', 'The range of frequencies a signal occupies', 'The speed of data transfer only', 'The distance a signal travels', 'The power of a signal', 'a', 'Bandwidth is the range of frequencies occupied by a signal.', 'easy'),
  ('What is modulation?', 'Amplifying a signal', 'The process of varying a carrier signal to transmit information', 'Storing data', 'Encrypting data', 'b', 'Modulation varies a carrier signal''s properties to encode information onto it.', 'easy'),
  ('What does TDM stand for?', 'Time Division Multiplexing', 'Total Data Management', 'Transmission Delay Method', 'Time Delay Modulation', 'a', 'TDM stands for Time Division Multiplexing.', 'medium'),
  ('What is the main function of an antenna in a communication system?', 'To amplify audio signals', 'To transmit and/or receive electromagnetic waves', 'To store data', 'To convert AC to DC', 'b', 'An antenna transmits and/or receives electromagnetic waves.', 'easy'),
  ('What is noise in a communication system?', 'The main carrier signal', 'Unwanted signals that interfere with the desired signal', 'A type of modulation', 'A type of antenna', 'b', 'Noise refers to unwanted interference with the desired signal.', 'easy'),
  ('What does the term "attenuation" mean in signal transmission?', 'The increase in signal strength', 'The reduction in signal strength over distance', 'The change in signal frequency', 'The encryption of a signal', 'b', 'Attenuation is the loss of signal strength as it travels.', 'medium')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'communication-systems';

-- ============================================================
-- Technical > Mechanical > Thermodynamics
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What does the First Law of Thermodynamics state?', 'Energy cannot be created or destroyed, only transformed', 'Entropy always increases', 'Heat flows from cold to hot', 'Pressure and volume are inversely proportional', 'a', 'The First Law is the conservation of energy principle.', 'easy'),
  ('What is the SI unit of heat energy?', 'Watt', 'Joule', 'Kelvin', 'Pascal', 'b', 'Heat energy is measured in Joules.', 'easy'),
  ('What does the Second Law of Thermodynamics state regarding entropy?', 'Entropy always decreases', 'The entropy of an isolated system always increases or remains constant', 'Entropy is always zero', 'Entropy has no physical meaning', 'b', 'The Second Law states entropy of an isolated system never decreases.', 'medium'),
  ('What is an isothermal process?', 'A process at constant pressure', 'A process at constant volume', 'A process at constant temperature', 'A process with no heat transfer', 'c', 'Isothermal means the temperature remains constant throughout the process.', 'medium'),
  ('What is an adiabatic process?', 'A process at constant temperature', 'A process in which no heat is transferred to or from the system', 'A process at constant pressure', 'A process with infinite heat transfer', 'b', 'An adiabatic process involves no heat exchange with the surroundings.', 'medium'),
  ('What is the efficiency of a Carnot engine dependent on?', 'The type of working fluid', 'The size of the engine', 'The temperatures of the hot and cold reservoirs', 'The pressure only', 'c', 'Carnot efficiency depends only on the hot and cold reservoir temperatures.', 'medium'),
  ('What is specific heat capacity?', 'The total heat content of a substance', 'The rate of heat transfer', 'The amount of heat required to raise the temperature of a unit mass by one degree', 'The pressure of a gas', 'c', 'Specific heat capacity is heat needed per unit mass per degree of temperature rise.', 'medium'),
  ('In a Carnot cycle, how many processes are there?', '2', '3', '4', '6', 'c', 'A Carnot cycle has 4 processes: two isothermal and two adiabatic.', 'medium'),
  ('What is the value of absolute zero in Celsius?', '-100 deg C', '-173.15 deg C', '-273.15 deg C', '-373.15 deg C', 'c', 'Absolute zero is -273.15 degrees Celsius.', 'easy'),
  ('What does enthalpy represent?', 'The pressure of a system', 'The volume of a system', 'The total heat content of a system', 'The entropy of a system', 'c', 'Enthalpy represents the total heat content of a thermodynamic system.', 'medium')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'thermodynamics';

-- ============================================================
-- Technical > Mechanical > Strength of Materials
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What is stress defined as?', 'Force per unit area', 'Force per unit volume', 'Force per unit length', 'Force per unit time', 'a', 'Stress is the internal force per unit cross-sectional area.', 'easy'),
  ('What is strain?', 'The force applied to a material', 'The ratio of change in dimension to the original dimension', 'The stress in a material', 'The elasticity of a material', 'b', 'Strain is the ratio of deformation to the original dimension.', 'easy'),
  ('What does Young''s Modulus measure?', 'The density of a material', 'The stiffness of a material (ratio of stress to strain)', 'The melting point of a material', 'The color of a material', 'b', 'Young''s Modulus quantifies a material''s stiffness.', 'medium'),
  ('What is the SI unit of stress?', 'Newton', 'Pascal', 'Joule', 'Watt', 'b', 'Stress is measured in Pascals (N/m^2).', 'easy'),
  ('What is a shear force?', 'A force perpendicular to a surface', 'A force that acts parallel to a surface, causing layers to slide', 'A force that stretches a material', 'A force that compresses a material only', 'b', 'Shear force acts parallel to a surface, causing adjacent layers to slide.', 'medium'),
  ('What is the neutral axis in a beam under bending?', 'The axis where bending stress is maximum', 'The axis where bending stress is zero', 'The bottom edge of the beam', 'The top edge of the beam', 'b', 'The neutral axis experiences zero bending stress.', 'medium'),
  ('What is a cantilever beam?', 'A beam fixed at one end and free at the other', 'A beam supported at both ends', 'A beam with no supports', 'A beam fixed at both ends', 'a', 'A cantilever beam is fixed at one end only.', 'easy'),
  ('According to Hooke''s Law, what is the relationship between stress and strain within the elastic limit?', 'Stress is inversely proportional to strain', 'Stress equals strain squared', 'Stress is directly proportional to strain', 'There is no relationship', 'c', 'Hooke''s Law states stress is proportional to strain within the elastic limit.', 'medium'),
  ('What is the term for the maximum stress a material can withstand before failure?', 'Yield strength', 'Ultimate tensile strength', 'Elastic limit', 'Fatigue strength', 'b', 'Ultimate tensile strength is the maximum stress before failure.', 'medium'),
  ('What is Poisson''s ratio?', 'The ratio of stress to strain', 'The ratio of lateral strain to longitudinal strain', 'The ratio of force to area', 'The ratio of length to width', 'b', 'Poisson''s ratio relates lateral strain to longitudinal strain.', 'medium')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'strength-of-materials';

-- ============================================================
-- Technical > Mechanical > Fluid Mechanics
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What is viscosity?', 'A measure of a fluid''s resistance to flow', 'A measure of fluid density', 'A measure of fluid pressure', 'A measure of fluid temperature', 'a', 'Viscosity measures a fluid''s internal resistance to flow.', 'easy'),
  ('What does Bernoulli''s equation relate?', 'Temperature and volume of a gas', 'Mass and energy', 'Pressure, velocity, and elevation of a flowing fluid', 'Force and acceleration', 'c', 'Bernoulli''s equation relates pressure, velocity, and elevation along a streamline.', 'medium'),
  ('What is the SI unit of pressure?', 'Newton', 'Pascal', 'Joule', 'Watt', 'b', 'Pressure is measured in Pascals.', 'easy'),
  ('What is a Newtonian fluid?', 'A fluid with zero viscosity', 'A fluid whose viscosity is constant regardless of shear rate', 'A fluid that only exists at high temperature', 'A fluid named after Isaac Newton''s density', 'b', 'A Newtonian fluid has constant viscosity independent of shear rate.', 'medium'),
  ('What does the continuity equation express in fluid mechanics?', 'Conservation of energy only', 'Conservation of mass in a flowing fluid', 'Conservation of momentum only', 'Conservation of charge', 'b', 'The continuity equation expresses conservation of mass in fluid flow.', 'medium'),
  ('What is buoyancy?', 'The downward force of gravity', 'The upward force exerted by a fluid on a submerged or floating object', 'The friction force in a fluid', 'The pressure at the bottom of a fluid', 'b', 'Buoyancy is the upward force a fluid exerts on an immersed object.', 'easy'),
  ('What is laminar flow?', 'Chaotic, irregular flow', 'Smooth, orderly fluid flow in parallel layers', 'Flow with no velocity', 'Flow only in gases', 'b', 'Laminar flow moves smoothly in parallel layers.', 'medium'),
  ('What is turbulent flow characterized by?', 'Smooth parallel layers', 'Chaotic and irregular fluid motion', 'Zero velocity', 'Constant pressure only', 'b', 'Turbulent flow is chaotic and irregular.', 'medium'),
  ('What does the Reynolds number help predict?', 'The temperature of a fluid', 'Whether a flow will be laminar or turbulent', 'The color of a fluid', 'The chemical composition of a fluid', 'b', 'The Reynolds number predicts the flow regime (laminar vs turbulent).', 'medium'),
  ('What is hydrostatic pressure dependent on?', 'The color of the fluid', 'The depth, density of the fluid, and gravitational acceleration', 'The temperature only', 'The container''s shape only', 'b', 'Hydrostatic pressure depends on depth, fluid density, and gravity.', 'medium')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'fluid-mechanics';

-- ============================================================
-- Technical > Civil > Structural Analysis
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What is a truss?', 'A structure of members connected at joints, typically triangulated', 'A solid concrete block', 'A type of foundation', 'A type of roofing material', 'a', 'A truss is a triangulated framework of members connected at joints.', 'easy'),
  ('What is the primary function of a column in a structure?', 'To carry only tensile loads', 'To carry axial compressive loads', 'To provide insulation', 'To carry lateral wind loads only', 'b', 'Columns primarily carry axial compressive loads.', 'easy'),
  ('What is a statically determinate structure?', 'A structure with infinite supports', 'A structure whose reactions can be found using equilibrium equations alone', 'A structure with no loads', 'A structure that cannot be analyzed', 'b', 'A statically determinate structure can be fully solved using equilibrium equations.', 'medium'),
  ('What is a bending moment?', 'A measure of axial force', 'A measure of the bending effect due to forces acting on a structural element', 'A measure of shear force only', 'A measure of torsion only', 'b', 'Bending moment measures the bending effect of forces on a beam.', 'medium'),
  ('What is the purpose of a foundation in a building?', 'To transfer loads from the structure to the ground', 'To provide aesthetic value', 'To insulate the building', 'To provide ventilation', 'a', 'Foundations transfer structural loads safely into the ground.', 'easy'),
  ('What type of support allows rotation but not translation?', 'A roller support', 'A pin (hinge) support', 'A fixed support', 'A free end', 'b', 'A pin/hinge support permits rotation but resists translation.', 'medium'),
  ('What is the degree of static indeterminacy?', 'The number of joints in a structure', 'The number of unknown reactions in excess of the available equilibrium equations', 'The number of members in a structure', 'The total load on a structure', 'b', 'It measures how many extra unknowns exist beyond what equilibrium equations can solve.', 'hard'),
  ('What is a cantilever structure?', 'A structure supported at both ends', 'A structure that is supported at only one end and projects horizontally', 'A structure with no supports', 'An underground structure', 'b', 'A cantilever is fixed at one end and free at the other.', 'easy'),
  ('What does the term "shear force" refer to in beams?', 'The force that stretches a beam', 'The internal force that causes one part of the beam to slide relative to the adjacent part', 'The force that compresses a beam only', 'The weight of the beam', 'b', 'Shear force is the internal force causing sliding between adjacent sections.', 'medium'),
  ('What is a fixed support capable of resisting?', 'Only translation', 'Only rotation', 'Translation in both directions and rotation (moment)', 'Nothing', 'c', 'A fixed support resists both translation and rotation.', 'medium')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'structural-analysis';

-- ============================================================
-- Technical > Civil > Surveying
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What is the primary purpose of surveying?', 'To determine the relative position of points on the earth''s surface', 'To design buildings', 'To test soil strength', 'To mix concrete', 'a', 'Surveying determines relative positions of points on the earth''s surface.', 'easy'),
  ('What instrument is commonly used to measure horizontal and vertical angles?', 'Thermometer', 'Theodolite', 'Barometer', 'Hydrometer', 'b', 'A theodolite measures horizontal and vertical angles.', 'easy'),
  ('What is a benchmark in surveying?', 'A type of measuring tape', 'A point of known elevation used as a reference', 'A type of soil test', 'A property boundary marker only', 'b', 'A benchmark is a fixed reference point of known elevation.', 'medium'),
  ('What is contouring used for?', 'To measure distances only', 'To represent the elevation of terrain on a map', 'To measure angles only', 'To test water quality', 'b', 'Contour lines represent terrain elevation on a map.', 'medium'),
  ('What does GPS stand for in surveying applications?', 'Global Positioning System', 'General Purpose Survey', 'Ground Plane Survey', 'Geographic Position Sensor', 'a', 'GPS stands for Global Positioning System.', 'easy'),
  ('What is triangulation in surveying?', 'A method using only straight lines', 'A method of determining locations using the geometry of triangles', 'A method using circles', 'A method using squares only', 'b', 'Triangulation determines positions using triangle geometry.', 'medium'),
  ('What is the purpose of a leveling instrument?', 'To determine differences in elevation between points', 'To measure horizontal distances only', 'To measure angles only', 'To measure temperature', 'a', 'A leveling instrument determines elevation differences.', 'medium'),
  ('What is chain surveying?', 'A method using only angular measurements', 'A method of surveying using linear measurements only, without angular measurements', 'A method using satellites', 'A method using photographs', 'b', 'Chain surveying relies purely on linear measurements.', 'medium'),
  ('What is a traverse in surveying?', 'A single straight line', 'A series of connected lines whose lengths and directions are measured', 'A circular path', 'A random set of points', 'b', 'A traverse is a series of connected, measured lines.', 'medium'),
  ('What does the term "datum" refer to in surveying?', 'A type of measuring tape', 'A reference surface or point from which elevations are measured', 'A type of map', 'A type of angle', 'b', 'A datum is the reference surface for measuring elevations.', 'medium')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'surveying';

-- ============================================================
-- Technical > Civil > Building Materials
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What is the primary ingredient in Portland cement?', 'Sand', 'Limestone', 'Gravel', 'Wood', 'b', 'Limestone (calcium carbonate) is the primary raw ingredient in Portland cement.', 'medium'),
  ('What is the standard curing period for concrete to achieve most of its strength?', '7 days', '14 days', '28 days', '60 days', 'c', 'Concrete is standardly cured for 28 days to reach most of its design strength.', 'medium'),
  ('What is the main component of steel?', 'Pure aluminum', 'Iron with a small percentage of carbon', 'Pure copper', 'Pure zinc', 'b', 'Steel is primarily iron alloyed with a small amount of carbon.', 'easy'),
  ('What is the purpose of adding water to cement?', 'To make it lighter', 'To initiate the hydration process, which causes it to harden', 'To change its color', 'To make it flammable', 'b', 'Water triggers hydration, the chemical reaction that hardens cement.', 'medium'),
  ('What is the water-cement ratio primarily affecting?', 'The strength and workability of concrete', 'The color', 'The smell', 'The weight only', 'a', 'The water-cement ratio significantly affects concrete strength and workability.', 'medium'),
  ('What type of brick is most commonly used in construction?', 'Ice brick', 'Burnt clay brick', 'Plastic brick', 'Rubber brick', 'b', 'Burnt clay bricks are the most common traditional construction brick.', 'easy'),
  ('What is aggregate in concrete?', 'Only water', 'Granular material such as sand, gravel, or crushed stone mixed with cement and water', 'Only cement', 'A type of steel', 'b', 'Aggregate is the granular filler material combined with cement and water.', 'medium'),
  ('What is the purpose of reinforcement (rebar) in concrete?', 'To provide color', 'To provide tensile strength, since concrete is weak in tension', 'To reduce cost only', 'To speed up drying', 'b', 'Rebar compensates for concrete''s weakness in tension.', 'medium'),
  ('What is timber primarily used for in construction?', 'Only decoration', 'Structural framing, flooring, and finishing', 'Only insulation', 'Only roads', 'b', 'Timber is used for framing, flooring, and finishing work.', 'easy'),
  ('What is the main disadvantage of using untreated timber in construction?', 'It is too strong', 'It is susceptible to decay, insects, and fire', 'It is too heavy', 'It is too expensive always', 'b', 'Untreated timber is vulnerable to decay, insect damage, and fire.', 'medium')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'building-materials';

-- ============================================================
-- Technical > EEE > Electrical Machines
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What is the primary function of a transformer?', 'To convert AC to DC', 'To change the voltage level of AC power', 'To store electrical energy', 'To generate electricity', 'b', 'A transformer steps AC voltage up or down.', 'easy'),
  ('What is the working principle of a DC motor based on?', 'The force experienced by a current-carrying conductor in a magnetic field', 'Chemical reactions', 'Heat transfer', 'Static electricity', 'a', 'DC motors work on the force exerted on a current-carrying conductor in a magnetic field.', 'medium'),
  ('What is the synchronous speed of a motor dependent on?', 'Voltage only', 'Supply frequency and number of poles', 'Current only', 'Resistance only', 'b', 'Synchronous speed depends on supply frequency and the number of poles.', 'medium'),
  ('What is slip in an induction motor?', 'The total speed of the motor', 'The difference between synchronous speed and rotor speed, expressed as a fraction of synchronous speed', 'The voltage drop in the motor', 'The current drawn by the motor', 'b', 'Slip is the fractional difference between synchronous and rotor speed.', 'medium'),
  ('What is the purpose of a commutator in a DC machine?', 'To increase voltage', 'To convert AC generated in the armature to DC output (or vice versa for motors)', 'To reduce current', 'To measure speed', 'b', 'The commutator performs mechanical rectification between AC and DC.', 'medium'),
  ('What is back EMF in a DC motor?', 'The voltage that increases current', 'The voltage induced in the armature that opposes the applied voltage', 'The starting voltage', 'The voltage across the field winding', 'b', 'Back EMF is induced in the armature and opposes the supply voltage.', 'medium'),
  ('What is an alternator?', 'A machine that converts AC to DC', 'A machine that converts mechanical energy into AC electrical energy', 'A machine that converts DC to mechanical energy', 'A machine that stores electrical energy', 'b', 'An alternator generates AC electricity from mechanical input.', 'easy'),
  ('What is the efficiency of a transformer typically dependent on?', 'Core losses and copper losses', 'Only voltage rating', 'Only current rating', 'Only size', 'a', 'Transformer efficiency depends on core (iron) losses and copper (winding) losses.', 'medium'),
  ('What type of motor is commonly used in ceiling fans?', 'Three-phase synchronous motor', 'Single-phase induction motor', 'DC series motor', 'Stepper motor', 'b', 'Ceiling fans typically use single-phase induction motors.', 'medium'),
  ('What is the purpose of a starter in an induction motor?', 'To increase speed', 'To limit the high starting current', 'To reverse direction', 'To measure voltage', 'b', 'A starter limits the high inrush current when starting an induction motor.', 'medium')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'electrical-machines';

-- ============================================================
-- Technical > EEE > Power Systems
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What is the standard frequency of AC power supply in India?', '50 Hz', '60 Hz', '100 Hz', '25 Hz', 'a', 'India uses a standard AC frequency of 50 Hz.', 'easy'),
  ('What is the purpose of a circuit breaker?', 'To increase voltage', 'To automatically interrupt current flow during a fault', 'To store energy', 'To measure power', 'b', 'A circuit breaker automatically interrupts current during faults.', 'easy'),
  ('What is the main advantage of transmitting power at high voltage?', 'Reduced current, which reduces power loss (I squared R losses)', 'Increased current', 'Reduced safety', 'Increased cost only', 'a', 'High voltage transmission reduces current and thus resistive power losses.', 'medium'),
  ('What is a substation used for?', 'To generate power', 'To transform voltage levels and control power distribution', 'To store power', 'To consume power', 'b', 'Substations transform voltage levels and manage power distribution.', 'medium'),
  ('What does the term "power factor" represent?', 'The ratio of real power to apparent power in an AC circuit', 'The total power consumed', 'The voltage level', 'The current level', 'a', 'Power factor is the ratio of real (useful) power to apparent power.', 'medium'),
  ('What is the purpose of a fuse in an electrical circuit?', 'To increase current flow', 'To protect the circuit by melting and breaking the circuit during overcurrent', 'To store charge', 'To regulate voltage', 'b', 'A fuse protects a circuit by melting and interrupting current during a fault.', 'easy'),
  ('What is meant by "three-phase power"?', 'An AC power system using three conductors carrying currents of the same frequency, offset by 120 degrees', 'A single conductor system', 'A DC power system', 'A system with three voltages of different frequencies', 'a', 'Three-phase power uses three currents of the same frequency, 120 degrees apart.', 'medium'),
  ('What is grounding (earthing) used for in electrical systems?', 'To increase voltage', 'To provide a safe path for fault currents and protect against electric shock', 'To reduce resistance for normal operation', 'To generate power', 'b', 'Grounding provides a safe path for fault current, protecting people and equipment.', 'medium'),
  ('What is the function of a relay in a power system?', 'To generate power', 'To detect faults and trigger protective devices like circuit breakers', 'To store energy', 'To measure temperature', 'b', 'Relays detect abnormal conditions and trigger protective devices.', 'medium'),
  ('What does kVA measure in electrical systems?', 'Real power only', 'Apparent power', 'Reactive power only', 'Resistance', 'b', 'kVA (kilovolt-amperes) measures apparent power.', 'medium')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'power-systems';

-- ============================================================
-- Technical > EEE > Control Systems
-- ============================================================
insert into public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
select id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, q.explanation, q.difficulty
from public.topics, (values
  ('What is a control system?', 'A system that manages, commands, or regulates the behavior of other devices', 'A system that only stores data', 'A system that generates power', 'A type of sensor only', 'a', 'A control system manages or regulates the behavior of other devices/processes.', 'easy'),
  ('What is the difference between open-loop and closed-loop control systems?', 'Closed-loop systems use feedback; open-loop systems do not', 'Open-loop systems use feedback; closed-loop systems do not', 'Both use feedback', 'Neither uses feedback', 'a', 'Closed-loop systems use feedback to correct their output; open-loop systems don''t.', 'medium'),
  ('What is feedback in a control system?', 'Amplifying the input signal', 'The process of returning part of the output to the input for comparison', 'Storing the output', 'Deleting the input', 'b', 'Feedback returns part of the output to be compared with the input.', 'medium'),
  ('What is the purpose of a PID controller?', 'To only amplify signals', 'To control a process using proportional, integral, and derivative actions', 'To only store data', 'To only measure temperature', 'b', 'A PID controller combines proportional, integral, and derivative control actions.', 'medium'),
  ('What does "stability" mean in a control system?', 'The system''s output remains bounded for a bounded input', 'The output is always zero', 'The output is always infinite', 'The output is random', 'a', 'A stable system produces a bounded output for a bounded input.', 'medium'),
  ('What is a transfer function?', 'The total power of a system', 'The ratio of the output to the input of a system in the Laplace domain', 'The physical size of a system', 'The cost of a system', 'b', 'A transfer function is the output-to-input ratio in the Laplace domain.', 'medium'),
  ('What is the purpose of a sensor in a control system?', 'To measure a physical quantity and provide feedback', 'To generate power', 'To store energy', 'To increase voltage', 'a', 'A sensor measures a physical quantity and feeds that data back to the system.', 'easy'),
  ('What is an actuator in a control system?', 'A device that measures temperature only', 'A device that converts a control signal into physical action', 'A device that stores data', 'A type of sensor only', 'b', 'An actuator converts a control signal into physical motion or action.', 'medium'),
  ('What is the Routh-Hurwitz criterion used for?', 'To calculate power consumption', 'To determine the stability of a system without solving for the roots of the characteristic equation', 'To measure temperature', 'To design sensors', 'b', 'The Routh-Hurwitz criterion determines stability without finding the roots directly.', 'hard'),
  ('What is a block diagram used for in control systems?', 'To show wiring diagrams only', 'To represent the functional relationship between components of a system', 'To show physical dimensions', 'To show cost breakdown', 'b', 'A block diagram shows the functional relationships between system components.', 'medium')
) as q(question_text, option_a, option_b, option_c, option_d, correct_option, explanation, difficulty)
where topics.slug = 'control-systems';
