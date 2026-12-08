type Status = "created" | "dispatched" | "delivered" | "returned";
type Event = { status: Status; timestamp: string };

const transitions: Record<Status, readonly Status[]> = {
  created: ["dispatched"],
  dispatched: ["delivered", "returned"],
  delivered: [],
  returned: [],
};

export function validateTimeline(events: readonly Event[]): string[] {
  const errors: string[] = [];
  if (events.length === 0 || events[0].status !== "created")
    errors.push("Timeline must begin with created");
  let previousTime = -Infinity;
  events.forEach((event, index) => {
    const time = Date.parse(event.timestamp);
    if (!Number.isFinite(time) || time < previousTime)
      errors.push(`Invalid timestamp at event ${index + 1}`);
    if (Number.isFinite(time)) previousTime = time;
    if (index > 0 && !transitions[events[index - 1].status]?.includes(event.status))
      errors.push(`Invalid transition at event ${index + 1}`);
  });
  return errors;
}
