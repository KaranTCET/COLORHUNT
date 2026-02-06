package dao;


import model.Score;

import java.sql.*;
import java.util.*;

public class ScoreDAO {

    public static boolean saveScore(Score s) {

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO scores(user_id,score,accuracy,level) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, s.getUserId());
            ps.setInt(2, s.getScore());
            ps.setDouble(3, s.getAccuracy());
            ps.setInt(4, s.getLevel());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public static List<Map<String,Object>> getLeaderboard() {

        List<Map<String,Object>> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql =
              "SELECT u.name, s.score, s.accuracy, s.level " +
              "FROM scores s JOIN users u ON s.user_id=u.id " +
              "ORDER BY s.score DESC LIMIT 10";

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);

            while (rs.next()) {
                Map<String,Object> map = new HashMap<>();
                map.put("name", rs.getString("name"));
                map.put("score", rs.getInt("score"));
                map.put("accuracy", rs.getDouble("accuracy"));
                map.put("level", rs.getInt("level"));

                list.add(map);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
