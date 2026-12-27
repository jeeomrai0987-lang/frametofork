import mqtt from 'mqtt';

export function startMqttSubscriber() {
  if (!process.env.MQTT_URL) return;
  const client = mqtt.connect(process.env.MQTT_URL);
  client.on('connect', () => {
    console.log('MQTT connected');
    client.subscribe('farm2fork/readings');
  });
  client.on('message', async (_topic, buffer) => {
    try {
      const payload = JSON.parse(buffer.toString());
      const response = await fetch(`http://127.0.0.1:${process.env.PORT || 5000}/api/ingest`, {
        method: 'POST', headers: { 'content-type': 'application/json', 'x-device-key': payload.apiKey },
        body: JSON.stringify(payload)
      });
      if (!response.ok) console.error('MQTT ingestion rejected:', await response.text());
    } catch (e) { console.error('MQTT message error:', e.message); }
  });
  client.on('error', e => console.error('MQTT error:', e.message));
}
