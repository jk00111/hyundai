package iit.hdLims.om.controller;

import java.util.List;

import iit.hdLims.om.service.Om02Service;
import iit.hdLims.om.vo.Om02SubVO;
import iit.hdLims.om.vo.Om02VO;
import iit.hdLims.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Om02Controller {

	@Autowired
	private Om02Service om02Service;

	/**
	 * 발주정보관리 화면 이동
	 * @return "/om/om0201M"
	 * @exception Exception
	 */
    @RequestMapping("om/om0201M.lims")
    public String om0201M(Model model, Om02VO om02VO) throws Exception {
    	model.addAttribute("om02VO", om02VO);
        return "/om/om0201M";
    }
    /**
	 * 발주정보관리 저장 전 중복 체크
	 * @return Boolean
	 * @exception Exception
	 */
    @RequestMapping("om/chkOmOrdrInfo.lims")
    @ResponseBody
    public Boolean chkOmOrdrInfo(Model model, Om02VO om02VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om02VO);
        return om02Service.chkOmOrdrInfo(map);
    }
    /**
	 * 발주정보관리 저장
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="om/omOrdrInfoSave.lims", method=RequestMethod.POST)
    @ResponseBody
    public int omOrdrInfoSave(Model model, @RequestBody Om02VO om02VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om02VO);
        return om02Service.omOrdrInfoSave(map);
    }
    /**
	 * 발주정보, 계획 조회
	 * @return List<Om02VO>
	 * @exception Exception
	 */
    @RequestMapping("om/selectOmOrdrList.lims")
    @ResponseBody
    public List<Om02VO> selectOmOrdrList(Model model, Om02VO om02VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om02VO);
        return om02Service.selectOmOrdrList(map);
    }
    /**
	 * 발주정보, 계획 디테일
	 * @return EgovMap
	 * @exception Exception
	 */
    @RequestMapping("om/selectOmOrdrDetail.lims")
    @ResponseBody
    public EgovMap selectOmOrdrDetail(Model model, Om02VO om02VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om02VO);
        return om02Service.selectOmOrdrDetail(map);
    }
    /**
	 * 발주정보, 계획 조회
	 * @return List<Om02SubVO>
	 * @exception Exception
	 */
    @RequestMapping(value="om/selectOmOrdrFixList.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<Om02SubVO> selectOmOrdrFixList(Model model, @RequestBody Om02SubVO om02subVO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om02subVO);
        return om02Service.selectOmOrdrFixList(map);
    }
    /**
	 * 발주정보, 계획 승인상태 확인
	 * @return EgovMap
	 * @exception Exception
	 */
    @RequestMapping("om/chkStateOmOrdrInfo.lims")
    @ResponseBody
    public EgovMap chkStateOmOrdrInfo(Model model, Om02VO om02VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om02VO);
        return om02Service.chkStateOmOrdrInfo(map);
    }

}
