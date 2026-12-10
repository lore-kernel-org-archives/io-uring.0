Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930934;
	b=bwDGi7juuGr+9M6LuEqJbS9m3yF0eWsxHmX9QSAEdZG5uDb7p6W8HMKiHwejar9kOJJz
	 wwDA8onXm1304lMFU5i6rdvaMYwARqU4b9zpzGXlJKSIAQUq0r5VR4TasynNBbyjg3gi0
	 cCWRqjZrwew3l0xcrgT64cCD66GdKt2/V88uwhl4aJUFHyXC1IWSCA3BeZ/9ASMEWI08j
	 IjPlc6hbteMk5E5w2RsrZxGQbTpgdsViAHdmk2O1biNrmaWMBRlHU0DaSoToKXwDKnJ8S
	 BZdOV4SmA36D4nOZoVkQopZUhwEfAZt8i346gMuiEjZgLSbXvjfWscXr0a5/bY7WKrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Cpka63E+3eHZG75eI6oTAIFhWBGSDAi7xIQkWuYuF2U=;
	b=Qu0KrERC+4AzIUslsuzCgGWr1MqqJc6NCzmmuEkL6ZbJsLgNDVtbZ06Po7TMquKkIE0r
	 8eg7hmhRuBRsp26IOj7G0Z0JVpuUsCapPCHAPHjxZCx0JXd80xbOfjHsRs7DgzkleQb5T
	 wptsB1QPU9p4aSOjFv+erFrGtaR4bn0D+QopH5xxLa3GQr/6FEbVABYLRirwQ4v6gUOyL
	 MFnkUuB6vso+78c+b9/fbbvMZjm0zj6v/9sXtn96FQWkyDZqn7jufuDLUpgjHhK+8PPIh
	 n7qhREqEzUizX2AKMlGoBh/YQAv3EJQiSXa0unvdh/Rvaux8a4UAvTcENVREACO5meQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Klty6oyh;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F0D60A260D
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 19:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F0D60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Klty6oyh
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4cde21f3efcso6117fac.3
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 11:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930932; x=1797535732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cpka63E+3eHZG75eI6oTAIFhWBGSDAi7xIQkWuYuF2U=;
        b=Klty6oyhEoLbo/ynRQLLTm8/ylCB7Y/IVpmS6+XVqeDTbg2JnCasLDiSEmPRfu3N5V
         mvdXTJ9rtTE0P6ohL6xHwE6FCrERbJ4UoEONGUe4Cq5MKj4iq+3c6WBxgLVyAvA5oRRa
         VaZwmH+fcENyM1gH7zXpWOgYlDQDgX2931UMoLcApwiWsZFuRbyDa1l4GWoiJBUfSAgi
         3VHWykcCotnsdx3OEJW6f+QLt8GV5/N3j+M0nsMrA+nNJP6NF3ZhPioowuFivFNuNiXM
         ts3RpwSdYbwpaYW8unZYbC+huJL7+2t4n8vwZUHdD1YyCcYhHUi4K2w09kOTW8o6m6fK
         5Gyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930932; x=1797535732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cpka63E+3eHZG75eI6oTAIFhWBGSDAi7xIQkWuYuF2U=;
        b=Qkq87LRWUCLpgocNNTWQq2avNvozVN9qQCwGOeZmFYDd0qOAaHeQThlGsq2KWVc44o
         xb/l+iptRl3VC68YGs5X5EuhTgZqbaDN2eNh3ws6dpdd9toJzZB1kkNvSlRLe+vva2S2
         AIFTQbBxAtCO7lX1XJY3QqUSshv726acW7Sc5U2FiLTzjo8A7xOkQKt9OQ/qGyI5Irty
         GJI+b8Aju2lYMo6CBG1S9uOdPqERTH8lMzW9bSsFGdLWeZxzqwsEC+CK2+RXBcXQDZKF
         fmwTq54SYplil8lltLaXEtZle2ahVL8wynmqhCLUT9RUghSINkjz/BQtu7BwNCWkTttR
         xwRA==
X-Forwarded-Encrypted: i=1; AL+hErHK5t3+8UAToizBEcUlCd4Usqw5Y8dEyik1wMDYudAweFSePHY8CZpPn5qfiBnbkVYSX1Q1EePShA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFX2IY6aE/3lr1LTZsQOdMd0slpVxyioEasToWKim7GmGGJXRAF
	atOLiMixOLG8IxxKk7hn9f2faqW9jzaqSwxlZlcGJR8okH7rmidC4fUE
X-Gm-Gg: AZFdTZdf8basd+0YR+t8jwrW0K3isOV7VJXB1mEacckwiwcnnPPcj3Q/p52XU9TpLqO
	WkF7hEVaQHcuYnhriu+s5g60kvlne9/X2i+keUF2UMU+kWmNoWMyAHbM7FcjFpC1e7Ul9gmoIdT
	9JEgk9Zy9BwTvaV3R/mu+Q1fcXXrQ2665lBsiKQrvWzQNaJdc4UQOQUuETdYVpbelYRvcVmeCZ+
	TYNNbax+Fnrdp3nwj4MhUnpESWTTYm0UmhXIES/ZEG6skjFl/BnaWbJGDl6K5Nc0Mr3vFVbVd0e
	2m34pwF8ZH67FtnHBk55tPdmg4yI2hpx1cyxizaz2ARWoiPrvb1fZdpOXPn675kTqTBmVXGODSx
	z/L5eePEzWx3ohnmr4L3tDqYbOH/cUyPX6VRH1zjSYemQCKtP0EnHpxr/E7/z7HhIWTeqhN61i/
	Mz9hMvnEZN7WhfdEB5f3vQgXseJzHgucvRiv4ABD3uesFVUaXMSTua0bt3zRVV9Lp+ZnXtcJsif
	6BzO39+19mXtsIq4abseMo5BV5XwvFP5SmOfgbtCuV3+IGRjq7S7q+/gzFxqrAiVAJ07bwZicKw
	AUg7aOtRSqoJIt0waosfuo/SBoyHbnqzHL9pGziyyGWn9ycnmdFHEddtIbYhkNltciBVDZBjmnZ
	4niETdtcfOE0yqTDnj54/lPCunhTgDW+fn89OjBLKsjqw3mv8T6Fq+F4KYw8kc6n2qLorkDmy80
	RufeWY6tHYPzzqiNcfqshwiYiT9Fe6JmxksFxluBz5LTuwzhKDz1lZWQgD2JBDscVEClcnO0NMu
	GLa
X-Received: by 2002:a05:6870:b020:b0:4bb:350c:c1d2 with SMTP id 586e51a60fabf-4fac3481f97mr104679fac.29.1796930932266;
        Thu, 10 Dec 2026 11:28:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:36 -0700
Subject: [PATCH v2 6/8] tty: forward io_uring commands to drivers
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-6-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

TTY file descriptors share the TTY core file operations. Add an optional
tty_operations callback for io_uring commands and dispatch it on TTY
and console file descriptors, as for ioctls.

Reject new commands after hangup, but forward cancellation of outstanding
commands to the driver that accepted them.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/tty_io.c       | 35 +++++++++++++++++++++++++++++++++++
 include/linux/tty_driver.h | 15 +++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index ce4702a44d75..cdd7e7134bbc 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -90,6 +90,9 @@
 #include <linux/ppp-ioctl.h>
 #include <linux/proc_fs.h>
 #include <linux/init.h>
+#ifdef CONFIG_IO_URING
+#include <linux/io_uring/cmd.h>
+#endif
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/wait.h>
@@ -456,6 +459,29 @@ static void tty_show_fdinfo(struct seq_file *m, struct file *file)
 		tty->ops->show_fdinfo(tty, m);
 }
 
+#ifdef CONFIG_IO_URING
+static int tty_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
+{
+	struct file *file = cmd->file;
+	struct tty_struct *tty = file_tty(file);
+
+	if (tty_paranoia_check(tty, file_inode(file), "tty_uring_cmd"))
+		return -EINVAL;
+	if (!tty->ops->uring_cmd)
+		return -EOPNOTSUPP;
+
+	return tty->ops->uring_cmd(tty, cmd, issue_flags);
+}
+
+static int hung_up_tty_uring_cmd(struct io_uring_cmd *cmd,
+				 unsigned int issue_flags)
+{
+	if (issue_flags & IO_URING_F_CANCEL)
+		return tty_uring_cmd(cmd, issue_flags);
+	return -EIO;
+}
+#endif
+
 static const struct file_operations tty_fops = {
 	.read_iter	= tty_read,
 	.write_iter	= tty_write,
@@ -464,6 +490,9 @@ static const struct file_operations tty_fops = {
 	.poll		= tty_poll,
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= tty_uring_cmd,
+#endif
 	.open		= tty_open,
 	.release	= tty_release,
 	.fasync		= tty_fasync,
@@ -478,6 +507,9 @@ static const struct file_operations console_fops = {
 	.poll		= tty_poll,
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= tty_uring_cmd,
+#endif
 	.open		= tty_open,
 	.release	= tty_release,
 	.fasync		= tty_fasync,
@@ -489,6 +521,9 @@ static const struct file_operations hung_up_tty_fops = {
 	.poll		= hung_up_tty_poll,
 	.unlocked_ioctl	= hung_up_tty_ioctl,
 	.compat_ioctl	= hung_up_tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= hung_up_tty_uring_cmd,
+#endif
 	.release	= tty_release,
 	.fasync		= hung_up_tty_fasync,
 };
diff --git a/include/linux/tty_driver.h b/include/linux/tty_driver.h
index 26fd80dc39e2..fdd5334f507f 100644
--- a/include/linux/tty_driver.h
+++ b/include/linux/tty_driver.h
@@ -238,6 +238,17 @@ enum tty_driver_subtype {
  *
  *	Optional.
  *
+ * @uring_cmd: ``int ()(struct tty_struct *tty, struct io_uring_cmd *cmd,
+ *			 unsigned int issue_flags)``
+ *
+ *	Handle an :c:macro:`IORING_OP_URING_CMD` submitted on a TTY file.
+ *	When %IO_URING_F_NONBLOCK is set, the callback must not sleep. Return
+ *	%-EAGAIN to have io_uring reissue the command from a blocking context.
+ *	A driver that marks a command cancelable must also accept
+ *	%IO_URING_F_CANCEL after hangup, when the port may no longer be live.
+ *
+ *	Optional: called only if provided, otherwise %-EOPNOTSUPP is returned.
+ *
  * @set_termios: ``void ()(struct tty_struct *tty, const struct ktermios *old)``
  *
  *	This routine allows the @tty driver to be notified when device's
@@ -468,6 +479,10 @@ struct tty_operations {
 		    unsigned int cmd, unsigned long arg);
 	long (*compat_ioctl)(struct tty_struct *tty,
 			     unsigned int cmd, unsigned long arg);
+#ifdef CONFIG_IO_URING
+	int (*uring_cmd)(struct tty_struct *tty, struct io_uring_cmd *cmd,
+			 unsigned int issue_flags);
+#endif
 	void (*set_termios)(struct tty_struct *tty, const struct ktermios *old);
 	void (*throttle)(struct tty_struct * tty);
 	void (*unthrottle)(struct tty_struct * tty);

-- 
2.53.0

