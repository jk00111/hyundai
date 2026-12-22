package iit.hdwp.sm.dao;

import iit.hdwp.sm.service.impl.Sm02ServiceImpl;
import iit.hdwp.sm.vo.RoleGpMenuVO;
import iit.hdwp.sm.vo.RoleGpVO;

import java.util.ArrayList;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm02DAO extends EgovAbstractMapper {

	private static final Logger LOGGER = LoggerFactory.getLogger(Sm02DAO.class);

	/**
	 * 권한그룹 조회
	 * */
	public List<RoleGpVO> selectRoleGpList(EgovMap map) {
		return selectList("sm02.selectRoleGpList", map);
	}

	/**
	 * 권한별 메뉴 조회
	 * */
	public List<RoleGpMenuVO> selectRoleMenuList(EgovMap map) {
		return selectList("sm02.selectRoleMenuList", map);
	}

	/**
	 * 권한그룹 저장
	 * */
	public void saveRoleGp(EgovMap map) throws Exception{
		List<RoleGpVO> list = new ArrayList<RoleGpVO>();
		list = (List<RoleGpVO>) map.get("list");

		if(list != null && list.size() > 0){
			try{
				insert("sm02.saveRoleGp", map);
			}catch(Exception e){
				System.out.println("e :"+e.getMessage());
			}
		}
	}

	/**
	 * 권한별 메뉴 저장
	 * */
	@SuppressWarnings("unchecked")
	public void saveRoleMenu(EgovMap map) throws Exception {
		List<RoleGpMenuVO> list = new ArrayList<RoleGpMenuVO>();
		List<RoleGpMenuVO> delList = new ArrayList<RoleGpMenuVO>();
		list = (List<RoleGpMenuVO>) map.get("list");
		delList = (List<RoleGpMenuVO>) map.get("delList");

		if(delList != null && delList.size() > 0)
			delete("sm02.deleteRolpMenu", map);

		if(list != null && list.size() > 0)
			insert("sm02.saveRoleMenu", map);

	}

}
