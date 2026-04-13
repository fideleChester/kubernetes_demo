set -e 

echo "Running load balancing test..."
echo "Sending 10 requests to the service..."
for i in {1..10}; do
  curl -s http://192.168.49.2:30264/ | grep "Hello from pod" &
done
wait
echo "Load balancing test completed. Check the responses to see which pods handled the requests."