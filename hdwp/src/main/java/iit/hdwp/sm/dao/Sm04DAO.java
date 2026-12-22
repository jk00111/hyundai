package iit.hdwp.sm.dao;

import iit.hdwp.mn.vo.UserInfoVO;

import java.util.ArrayList;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm04DAO extends EgovAbstractMapper {

	private static final Logger LOGGER = LoggerFactory.getLogger(Sm04DAO.class);

	public List<UserInfoVO> selectUserList(EgovMap egovMap) {
		return selectList("sm04.selectUserList",egovMap);
	}

	public List<UserInfoVO> selectSelUserList(EgovMap egovMap) {
		return selectList("sm04.selectSelUserList",egovMap);
	}

	public List<UserInfoVO> selectDrmUserList(EgovMap egovMap) {
		return selectList("sm04.selectDrmUserList",egovMap);
	}

	public List<UserInfoVO> selectSelDrmUserList(EgovMap egovMap) {
		return selectList("sm04.selectSelDrmUserList",egovMap);
	}

	/**
	 * SM_USER 저장
	 * @return
	 * */
	public void saveSmUser(EgovMap map) throws Exception {
		List<UserInfoVO> list = new ArrayList<UserInfoVO>();
		list = (List<UserInfoVO>) map.get("list");
		if(list != null && list.size() > 0){
			insert("sm04.saveSmUser", map);
		}
	}

	/**
	 * 비밀번호 초기화
	 * @return
	 * */
	public void reSetPw(EgovMap map) throws Exception {
		update("sm04.smUserPwReSet", map);
	}

	/**
	 * 사용자 존재여부 조회
	 */
	public Integer selectUserCnt(EgovMap map) throws Exception {
		return selectOne("sm04.selectUserCnt", map);
	}

	public int resetEndUser(EgovMap map) {
		return update("sm04.resetEndUser", map);
	}

}
