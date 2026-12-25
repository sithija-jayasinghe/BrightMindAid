export default function DatabaseUnavailable({ onRetry }) {
  return (
    <div className="text-center py-16 upload-area" role="alert">
      <p className="text-3xl mb-2">Study materials are unavailable right now</p>
      <p className="text-gray-500 mb-6">We can't reach the library at the moment. Please try again later.</p>
      <button type="button" onClick={onRetry} className="btn-primary">Try again</button>
    </div>
  );
}
