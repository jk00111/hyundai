package iit.hdwp.util.egov.file;

import iit.hdwp.sc.vo.Sc01ImgVO;
import iit.hdwp.util.egov.EgovWebUtil;

import java.io.File;

public class EgovFileWizDeleteUtil extends EgovFormBasedFileUtil{
	/**
	 * 파일을 wizDelete 처리한다.(wiz)
	 *
	 * @param request
	 * @param where
	 * @param maxFileSize
	 * @return
	 * @throws Exception
	 */
	public static boolean wizDeleteFiles(String stordFilePath, Sc01ImgVO sc01ImgVO) throws Exception {
		File f = new File(EgovWebUtil.filePathBlackList(stordFilePath + sc01ImgVO.getChekImgPathNm().replace("/", EgovFormBasedFileUtil.SEPERATOR) + sc01ImgVO.getChekImgSaveFileNm()));
		boolean value = false;
		//System.out.println("exists:::" + f.exists());
		if(f.exists()) {
			value = f.delete();
		}
		return value;
	}
}
