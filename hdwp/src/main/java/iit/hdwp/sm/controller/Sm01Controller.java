package iit.hdwp.sm.controller;

import iit.hdwp.sm.service.Sm01Service;
import iit.hdwp.sm.vo.MenuVO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sm01Controller {

	@Autowired
    private Sm01Service sm01Service;

    /**
	 * 메뉴관리 화면 이동
	 * @return "/sm/sm02"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm01.hdwp")
    public String sm01() throws Exception {
        return "/sm/sm0101M";
    }

    /**
	 * 메뉴목록 조회
	 *
	 * @param MenuVO
	 * @return List<MenuVO>
	 * @throws Exception
	 * @retrun List<MenuVO>
	 */
	@RequestMapping("sm/selectMenuList.hdwp")
	@ResponseBody
	public List<MenuVO> selectMenuList(HttpServletRequest request, MenuVO menuVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(menuVO);
		return sm01Service.selectMenuList(egovMap);
	}


	/**
	 * 메뉴목록 저장
	 *
	 * @param MenuVO
	 * @return List<MenuVO>
	 * @throws Exception
	 * @retrun List<MenuVO>
	 */
	@RequestMapping("sm/menuSave.hdwp")
	@ResponseBody
	public int menuSave(HttpServletRequest request, MenuVO menuVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(menuVO);
		return sm01Service.menuSave(egovMap);
	}

}
