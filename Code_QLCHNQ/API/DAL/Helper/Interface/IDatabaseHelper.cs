using System.Data;

namespace DAL.Helper.Interface
{
    public interface IDatabaseHelper
    {
        IDbConnection CreateConnection();
        Task<IEnumerable<T>> QueryAsync<T>(string sql, object? param = null);
        Task<T?> QueryFirstOrDefaultAsync<T>(string sql, object? param = null);
        Task<int> ExecuteAsync(string sql, object? param = null);
    }
}
