package iit.hdwp.sm.dao;

import iit.hdwp.sm.vo.RoleGpUserVO;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm03DAO extends EgovAbstractMapper {

	public List<RoleGpUserVO> selectRoleUserList(EgovMap egovMap) throws Exception {
		return selectList("sm03.selectRoleUserList", egovMap);
	}

	/**
	 * 권한별 유저 저장
	 * */
	public void saveRoleUser(EgovMap map) throws Exception {
		List<RoleGpUserVO> list = new ArrayList<RoleGpUserVO>();
		List<RoleGpUserVO> delList = new ArrayList<RoleGpUserVO>();
		list = (List<RoleGpUserVO>) map.get("list");
		delList = (List<RoleGpUserVO>) map.get("delList");
		if(list != null && list.size() > 0){
			insert("sm03.saveRoleUser", map);
		}

		if(delList != null && delList.size() > 0){
			delete("sm03.deleteRolpUser", map);
		}

	}

}
